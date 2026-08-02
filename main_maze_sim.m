%% Setup
clear; close all; clc;
set(0,'DefaultFigureWindowStyle','normal');   % force real interactive windows, not docked/inline

scenario = buildMaze();

plat = uavPlatform("UAV",scenario,"ReferenceFrame","ENU", ...
    "InitialPosition",[0 0.5 1],"InitialOrientation",eul2quat([0 0 0]));
updateMesh(plat,"quadrotor",{2.5},[1 0 0],[0 0 0],eul2quat([0 0 0]));

lidarModel = uavLidarPointCloudGenerator("AzimuthResolution",1, ...
    "ElevationLimits",[0 0],"MaxRange",20,"UpdateRate",5,"HasOrganizedOutput",true);
lidar = uavSensor("Lidar",plat,lidarModel,"MountingLocation",[0 0 0]);

%% 3D scene window — create ax ONCE, reuse forever, never overwrite
figure(1);
[ax] = show3D(scenario);
axis(ax,'equal');
xlim(ax,[-3 10]); ylim(ax,[-3 10]); zlim(ax,[0 4]);
view(ax,45,30);
hold(ax,'on');

wallPatches = findobj(ax,'Type','Patch');
set(wallPatches,'FaceAlpha',0.3);

setup(scenario);

%% 2D live map window — completely separate figure/axes, never touches ax
figure(2); %[output:76b4ca2c]
mapAx = axes; %[output:76b4ca2c]
xlim(mapAx,[-2 10]); %[output:76b4ca2c]
ylim(mapAx,[-2 10]); %[output:76b4ca2c]
title(mapAx,'Live 2D Occupancy Map'); %[output:76b4ca2c]

%% SLAM setup
slamObj = lidarSLAM(10,20,1000);
slamObj.TranslationSearchRange = [1 1];
slamObj.RotationSearchRange = deg2rad(15);

waypoints = [0 0.5;   % start
             0 3.8;   % end of entry corridor (walls at y=4)
             1 5;     % center of room 1
             3 5;     % enter turn corridor (centered y=5, between walls 4.4/5.6)
             6 5;     % end of turn corridor
             7 6];    % center of room 2
wpIdx = 1;
pos = [0 0.5 1];
posHistory = pos;
acceptedCount = 0;
scanList = {};
poseList = [];

%% Main loop
for step = 1:2000 %[output:group:726cf4e8]
    target = [waypoints(wpIdx,:) 1];
    dir = target - pos;
    if norm(dir) < 0.1
        wpIdx = min(wpIdx+1, size(waypoints,1));
    else
        pos = pos + 0.05 * dir/norm(dir);
    end
    posHistory(end+1,:) = pos;

    move(plat, [pos 0 0 0  0 0 0  eul2quat([0 0 0]) 0 0 0]);
    advance(scenario);
    updateSensors(scenario);

    [isUpdated, sampleTime, ptCloud] = read(lidar);

    if isUpdated
    [ranges,angles] = pointCloudToScan(ptCloud);
    scan = lidarScan(double(ranges),double(angles));

    isAccepted = addScan(slamObj,scan);   % keep this — useful to log/compare, not to build the map from
    if isAccepted
        acceptedCount = acceptedCount + 1;
    end

    % Ground-truth based storage — this is what the map will actually use
    scanList{end+1} = scan;
    poseList(end+1,:) = [pos(1) pos(2) 0];   % theta=0 since the drone never rotates in your current waypoint logic
end

    if numel(scanList) > 0 && mod(numel(scanList),10) == 0
    liveMap = buildMap(scanList, poseList, 10, lidarModel.MaxRange);
    cla(mapAx);
    show(liveMap,'Parent',mapAx); %[output:76b4ca2c]
    xlim(mapAx,[-2 10]); ylim(mapAx,[-2 10]);
    title(mapAx, sprintf('Live Occupancy Map (%d scans)',numel(scanList)));
    drawnow limitrate
end

    plot3(ax, posHistory(:,1), posHistory(:,2), posHistory(:,3), 'r-','LineWidth',1.5);
    show3D(scenario,"Time",sampleTime,"FastUpdate",true,"Parent",ax);
    drawnow limitrate
end %[output:group:726cf4e8]

%% Local functions (keep at the bottom of the same file)
function scenario = buildMaze()
    scenario = uavScenario("UpdateRate",5,"ReferenceLocation",[0 0 0]);
    wallHeight = [0 3];
    gray = [0.6 0.6 0.6];

    function addWall(x1,y1,x2,y2)
        thickness = 0.1;
        if x1==x2
            verts = [x1-thickness y1; x1+thickness y1; x1+thickness y2; x1-thickness y2];
        else
            verts = [x1 y1-thickness; x2 y1-thickness; x2 y1+thickness; x1 y1+thickness];
        end
        addMesh(scenario,"polygon",{verts,wallHeight},gray);
    end

    addWall(-0.6,0, -0.6,4);
    addWall( 0.6,0,  0.6,4);
    addWall(-0.6,4, -0.6,6);
    addWall( 2.6,4,  2.6,6);
    addWall(-0.6,6,  2.6,6);
    addWall(2.6,4.4, 6,4.4);
    addWall(2.6,5.6, 6,5.6);
    addWall(6,4.4, 6,7.4);
    addWall(8,4.4, 8,7.4);
    addWall(6,7.4, 8,7.4);
end

function [ranges, angles] = pointCloudToScan(ptCloudObj)
    pointCloud = ptCloudObj.Location;
    [numBeams, numAzimuths, ~] = size(pointCloud);
    horizontalBeam = round(numBeams/2);
    beamWindow = 2;
    ranges = zeros(numAzimuths,1,'single');
    angles = zeros(numAzimuths,1,'single');
    startBeam = max(1, horizontalBeam-beamWindow);
    endBeam   = min(numBeams, horizontalBeam+beamWindow);

    for az = 1:numAzimuths
        bestRange = single(inf);
        bestAngle = single(0);
        for beam = startBeam:endBeam
            x = pointCloud(beam,az,1);
            y = pointCloud(beam,az,2);
            if isnan(x) || isnan(y), continue; end
            r = hypot(x,y);
            if r < bestRange
                bestRange = r;
                bestAngle = atan2(y,x);
            end
        end
        ranges(az) = bestRange;
        angles(az) = bestAngle;
    end
end

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:76b4ca2c]
%   data: {"dataType":"image","outputData":{"dataUri":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAjAAAAFRCAYAAABqsZcNAAAQAElEQVR4Aeydb4wV1f2Hz\/bXEhMIbYxBpUQlUt8UE4MoYhqhIbSmWJqAgYQ3mDQYo6WBxIAvTLoaa4MxgZTWEH0jb2ggYFIqqS0hQdIICK5taJrW0gAtQdzaardQLbX1xzNyrrN37+7O7t57599j+N6ZOX+\/5znjzGfPOTPzmauvvvpjTQaeA54DngOeA54DngNlOgc+E\/xPAhKQgAQkIIExEjB53gQUMHn3gPVLQAISkIAEJDBmAgqYMSMzgwQkIIH8CeiBBOpOQAFT9zPA9ktAAhKQgARKSEABU8JO02UJ5E9ADyQgAQnkS0ABky9\/a5eABCQgAQlIYBwEFDDjgGaW\/AnogQQkIAEJ1JuAAqbe\/V+51m\/fvj0cPnw4rF27dti2ZUkzbOYxRKxYsSK8+uqriT\/4hO3ZsyfMnDlzDKXUO2kzw3S\/zps3L+zfv7\/Bd9OmTR2FRfn0Jz6lK4p+4Av76Tj8pd+jcZyOL9s+bYcBLMrmu\/5Wj4ACZlx9aiYJjEyAC\/z69evDpEmTBiWcPn16ePHFFwM3gkERHmQiMHfu3Ea6G2+8cQjfRmSbdxAmc+bMCadPnw67du0aVPrDDz8cpkyZMiiMA\/r4\/vvvZ7dhHBPeCCjZDm2HASxgUjL3dbdiBBQwFetQmzM6gdWrV4f58+eHrVu3jp54HCm4Qd11111JzkOHDiV1Ud+qVavCuXPnkpvuypUrHYlJCGX7uXDhQrh06VIiFOII1u23356wzFbCxFItW7Ysqfv48eONgvCDEbVbbrmlEZbeWbJkSeJfPAfYImgJT6cr2z4MEGwwKZvv+lsAAm10QQHTRpgWVQ4C6SkkhvQZ3icses9flkwHMFSOGCGcERXSRSMf4a0s3ljfeuutsHHjxkaSU6dOhWeeeSZwM77mmmvCHXfc0Yij\/lg22+byOSY8GuljZvYJJ00Mi\/6yJSymeeKJJwZNu6TzxBsyZUXjBk14uozHHnssEB7TUDbx0SgzxrGN8bCEKXljmWw5Jpz4WEbzFvGS5ka+WbNmJaKGEYF0esqhPOqOFjnEvqV\/YRHjOSYuXU7cT9f1zjvvJMGEPfvss4ERNfzCvyTiyg\/x3OQJf+ONN5JQthwTTnwSmPohDBbRJ7aRXUzW3DbSky\/GN7OnDMKIj3nJQx8Sh8GKONJgpCc8WnM8DGgH\/NN1k1eTQDcJKGC6Sdu6Ckfg9ddfTwQFN6J4A7vzzjuTv7a5MTJkzs3vnnvuGeQ7oylc6AcFXj7ggs6F\/fJu4C9Vtmk7evRoYxQGoUMcN6nmv+LT5VMPx6SNRnryxeOs26997WtJ22J6yqV8jnt7e5MbMvvR4PLQQw\/Fw2T7rW99a1A6fIllsKXMJOGVH+Lx9dixY+Hdd98NafGGiOOYcOKvZBmy+fDDD8Of\/vSnZETj2muvDdOmTQtTp05NyvvrX\/\/aSE8frlmzJknXCLy8w4hY+iaNiIDF5ajkH8dPPfVUIH8SkPqJdXHTPnPmTComhB07doQXXnhhUBgHrfKQlzLwm3jSReO8iYIohrGFHecf+\/j\/yCOPDGob\/UM+8hPPFBVp07Z06dJB7SIPfRjTMCoURwRb9R\/xMI1sRmpHLLPAW12rEAEFTIU606aMnUAUFNzAEC6UENdZIEC4aDPfz41n8+bNyXQQW44XLlw4rmmg8+fPU01i3HRuuummZCSBcplq4qZIJH5wY6IejpmCIH7dunVDRBfxWYwpLAQG5TBCRB7Kp544tUYcRn3EX3fddWwaFsugHPaJmDFjRsKCsjgmL2WkfeWmffLkyeQGHMUbW26QhDNCRd7hLNYFF\/qKPmP044MPPmhkoT8XL16c9BP1Rx+pA+HTSHh5p9lHyms1LRLX2gwMDIT+\/v7LOUPA1+XLl7d9GpLzKp4H+I\/FUTymnmgH\/UZ4bBsCECGI2F6wYEGj7ZE9eWhD4viVH84xymBLULOoinWQBoMpbEkLA1i0Kpd4TQLdIqCA6RZp6yksgX379iUCghsjgoW\/ULkxMjrDhZ8LNcaiXIbV2XLcfNHP2sC0IOCmSllxtIcyWJvDTQNBwU2fevDnpZdeIjpwI+GGgrGfBGb8OXjwYHLzJXlsN+VTD2EYf\/HTzuZRJ+KwKDa4ibNPGEYZlDWSr3EahVEqWLPlpk04ZYxkb775ZiLcEBpf+tKXkqSIzGSn6QdBxlQJN2j6syk6KSfNs6+vL0mS7psk4PJP7KPLuxP\/N0wJkSXnAucX\/NNTN7SHdsOKfqMY8iCiEC2IF8IwuDIltmXLlkGjbcRh9A\/nNvtsOWYfi8eM\/OADxugZcc2Gr7BpDvdYAt0ioIDpFmnrKSwBpi6YwuBG941vfCO56PPX\/ljFAQ3kphJv6ggiwtLGzYV6uBFluWmn8462zyhITNPqRhzjhttyo+KGdfbs2eSveEYoWqUlvlV4lrDImlEDWLOFPeGj5X\/\/\/fcDf\/nDjxEHGLIeI50Pvty8n3\/++WS9URylSKfpxn6rUYoohmkD8c1+MNKCcI3cEQiIGfqlOW2rY0bzED0bNmwIDz74YIgjMM1ph6ufdJzzCON0XsQM5VI+aTQJFIWAAqYoPaEfuRGIooO\/cFkXwY0x\/pUb5\/sJax7a50LPBb\/ZcYQJ6bnwp28+\/BXNzYV64k2bGzBpmUaKNwjWISAkGEH43Oc+l9y0yROnN+JNuvmmEkUL8dzkm\/0KIQSmePCDuDh9ww3ttttuCzfddFMyMsFf4cTH8tjPYtyUKWskXyNrbs6wZovgI3y0OiiftDFdZBiP2cKI+qMAjaNCxKWNNKQlDB6MBLGfnt7jGIt9xH5Woz2MbNA+OJOPLceEE09YK4tChvONc4O+pB3kIz9TSeTDb84RzhXOGcKJhxHlR8FE2rEa5zXnN4KK6STKxf90OfgGm3SY+xLoJgEFTDdpW1fXCPCXNxf2tPGXOTf3Vk5E0UFc+sbIhZzpBS7g\/DWcLi8tTsgXjeH8I0eOJIeImJgnTmdw4d+5c2cylUPa06dPJ+tCYvn4TmZuRL\/61a8C0z4cM6VDWXFqIPoZb7qxrhhPnmbjZogflEN5xFP+r3\/962QajRs7+YmnPOKzGjdNyiI9ZVMGZVFm9JW4NGtYcEx4FkuP\/nBDp850vhiP7+n602nifvQRHnChvDitFNOwjSKW6TGEBGFZLE5vxXrY0t4ojtNlcF5yfuJzNM4HzrsoxshH\/ti2tN+IzngeUA9lxPzpekbbj9OH5I9GfdQb+wkGsCAMNqOVabwEOkVAAdMpspY7lECBQ6KQwEWEQ\/rGyF\/EcVifeIy\/Slmjwn4rI0\/8Czodz83ogQceGPQyNMqhvHQ66qMMwlgTw82K\/WiU8+ijjyYiiHTp\/MQNNyXz05\/+NHkKKpZDuZSPUNu7d28MTkZi8J+bOjd3brCNyBF2KIsy00nwJ\/pKeJp1WtgQN5pxo8Yn0kWBwH406k+zYD\/6k57SowzCuQmTl+PHH388WV\/EcdoY+WFkCTHBqEY6bqR9fKGOdJrdu3cP6vsYB3+mfWAVw9hy3Nvby26S78c\/\/nEiNJOAyz9pv7dt2zaobzmHMPxuHj25nLXlP86lZp9JmPYbBpQJE9gQr0kgDwIKmDyoW2fHCCAGGPZuZQyJc6OIabjBpB2J4VzE0+HsE5Yuk7SEj2TcqFlgmc7Hosu0OIr5KS+djvpiHFt8Tcc3l5POT9x3v\/vdZB1LczkXL14MxMeyKJfyMfZjOKzwny02HDfKJw9bysDS5RBHfa3aTNpmsUhY2vABhrEM\/MAfyqUe0lI3x2w5TrNgn3TEs098NMQQZRNHmZQd49JbfMdPbtqtFq1GH1uVEeumDozjdNnpfeqhnaSLxjHhMV2sK8an6yQd6WMcPDCO2ca8pCEtZdJmysDYJwwfyZM2wojDYAALmMRyCNck0G0CdRIw3WZbifriPDtz7OkGpYea2U\/HuS+BkQiw1of1Nox+xGmJkdIXIY6pJUY70qM4RfArDx9gAAuY5FG\/dUogElDARBJuhxBAvPCSLKYQ0pHcgHg3ClMMGPuEpdO4L4FWBFg3FNdmpKclWqUtUhijE6yFQnjV+Vyn7TCABUyK1Ef60kkCxSxbAVPMfsndKy5UL774YuIHf20lO1d+mE9n\/pt1FgxLM09P2JVoNwUkwPQJUwLpqYA83Ix+5OULN12mSzD2x8KAaRimnDjnx5KvSmlpOwxgUaV22ZZyElDAlLPfOu71P\/7xj\/D0008n79JorozHaxE16flvwprTeSwBCUigHQQsQwKtCChgWlExLPziF79IbDgU8ZFN4tP7HKft+uuvD5oMPAc8ByZyDqSvKe5LIBJQwEQSbttOgAsWj6ay2E97KcigrAz0O+9zl8f\/uZ60\/SJlgaUmoIApdffl53x6yii9n\/aICw4LfHmp24EDB0JZ7MSJE0kz9LvzfSbrzjNO\/39XRt74zMvzkv8p\/ZFAioACJgXD3WwEWk0ZtQqLpfGyqzIZa3u4aLItgt9ZfcDfsvldRp\/pD\/3uD3DolsVriVsJpAkoYNI03M9EgHd38Gg1Typh7BOWKXMJEvGyt9\/+9rcl8HSwi2X0u4w+Q12\/oaBJIF8CCph8+Zeg9qEu8igl74HgfR4Y+4QNTWmIBCQgAQlIoDMEFDCd4VqZUnlXBu\/MaH5\/CO+B4F0eGPuVabANkYAEJCCBUhAovIApBUWdlIAEJCABCUigqwQUMF3FbWUSkIAEJCCBrhCofCUKmMp3sQ2UgAQkIAEJVI+AAqZ6fWqLJCABCeRPQA8k0GECCpgOA7Z4CUhAAhKQgATaT0AB036mligBCeRPQA8kIIGKE1DAVLyDbZ4EJCABCUigigQUMFXsVduUPwE9kIAEJCCBjhJQwHQUr4VLQAISkIAEJNAJAgqYTlDNv0w9kIAEJCABCVSagAKm0t1r4yQgAQlIQALVJNAZAVNNVrZKAhKQgAQkIIGCEFDAFKQjdEMCEpCABCQggewEFDDZWZlSAhKQgAQkIIGCEFDAFKQjdEMCEpBA\/gT0QALlIaCAKU9f6akEJCABCUhAAlcIKGCugHAjAQnkT0APJCABCWQloIDJSsp0EpCABCQgAQkUhoACpjBdoSP5E9ADCUhAAhIoCwEFTFl6Sj8lIAEJSEACEmgQUMA0UOS\/owcSkIAEJCABCWQjoIDJxslUEpCABCQgAQkUiEBKwBTIK12RgAQkIAEJSEACIxBQwIwAxygJSEACEpDAqARMkAsBBUwu2K1UAhKQgAQkIIGJEFDATISeeSUgAQnkT0APJFBLAgqYWna7jZaABCQgAQmUm4ACptz9p\/cSyJ+AHkhAAhLIgYACJgfoVikBCUhAAhKQwMQIKGAmxs\/c+RPQAwlIQAISqCEBBUwNO90mS0ACEpCABMpOQAEz0R40vwQkIAEJSEACXSeggOk6ciuUgAQkIAEJSGCiBBQwEyVofglIQAISkIAEuk5AAdN15FYoAQlIQAL5kFgcyQAAEABJREFUE9CDshNQwJS9B3Pyf9OmTeHw4cOJ7dmzJ8ycOTMnT6xWAhKQgATqSEABU8den2Cb165dG+bMmRPWrVsXVq1alZTW29ubbP2RgASyETCVBCQwMQIKmInxq2XuGTNmhIGBgdDf3x9OnToVTp48GaZMmeIoTC3PBhstAQlIIB8CCph8uJe61rNnz4apU6eGadOmJaJl1qxZiYhBzLRq2OTJkwPWKs6wvAhYrwSKT8DrRvH7KE8PFTB50i9p3Vu3bg0vvPBCeOaZZ8KOHTvCwYMHw8aNG4dtzaJFi8LSpUvD7Nmzh01jhAQkIIFmAqyt4\/rRHO6xBCCggIGCNiYCLOBds2ZN2LBhQ5g\/f36YO3du2L59+7BlHDlyJBw4cCCZboqJ3EpAAhIYjQCjuidOnBgtmfE1JaCAqWnHj7fZ\/EXElFFfX184evRoUsy+ffvC9OnTw4oVK5Lj5h\/WymAXL15sjvJYAhKQwLAEuGZw7Rg2gRG1JlBTAVPrPrfxEpCABCQggdITUMCUvgu72wCGdHnqiMeo582bl1S+ZMmS5KmkY8eOJcf+SEACEpBARQkUqFkKmAJ1RllcYcHuuXPnwpYtW5IX2fEI9aOPPuoal7J0oH5KQAISqAABBUwFOjGPJqxevTpZwMsi3uXLlyte8ugE65RA\/QjYYgk0CChgGijckYAEJCABCUigLAQUMGXpKf2UgATyJ6AHEpBAYQgoYArTFToiAQlIQAISkEBWAgqYrKRMJ4H8CeiBBCQgAQlcIaCAuQLCjQQkIAEJSEAC5SGggClPX+XvqR5IQAISkIAECkJAAVOQjtANCUhAAhKQgASyEyiTgMneKlNKQAISkIAEJFBpAgqYSnevjZOABCQgAQlUk4ACppr9aqskIAEJSEAClSaggKl099o4CUhAAvkT0AMJdIKAAqYTVC1TAhKQgAQkIIGOElDAdBSvhUtAAvkT0AMJSKCKBBQwVexV2yQBCUhAAhKoOAEFTMU72OblT0APJCABCUig\/QQUMO1naokSkIAEJCABCXSYgAKmw4DzL14PJCABCUhAAtUjoICpXp\/aIglIQAISkEDlCXRcwFSeoA2UgAQkIAEJSKDrBBQwXUduhRKQgAQkIIFRCZhgFAIKmFEAGS0BCUhAAhKQQPEIKGCK1yd6JAEJSCB\/AnoggYITUMAUvIN0TwISkIAEJCCBoQQUMEOZGCIBCeRPQA8kIAEJjEhAATMiHiMlIAEJSEACEigiAQVMEXtFn\/InoAcSkIAEJFBoAgqYQnePzklAAhKQgAQk0IqAAqYVlfzD9EACEpCABCQggREIKGBGgGOUBCQgAQlIQALFJNBawBTTV72SgAQkIAEJSEACCQEFTILBHwlIQAISkMDECVhC9wgoYLrH2pokIAEJSEACEmgTAQVMm0BajAQkIIH8CeiBBOpDQAFTn762pRKQgAQkIIHKEFDAVKYru9uQtWvXhsOHDye2f\/\/+MG\/evO46YG2FJKBTEpCABLpFQAHTLdIVqmfFihXh\/vvvDzt27Ajz588PfX19YcOGDWHmzJkVaqVNkYAEJCCBIhNQwBS5dwrq2+233x5Onz4dtm7dmni4cePGsHz58nDq1KnkOL8fa5aABCQggboQUMDUpafb1E5GWWbNmhXOnz\/fphItRgISkIAEJDB2AgqYsTMbNkedIj788MPA2hfWwbAdaQ3M5MmTA1YnPrZVAhKYOAGvGxNnWOUSFDBV7t0Otu3uu+8Ojz\/+eLIG5ty5cyOugVm0aFFYunRpmD17dgc9smgJSKBqBBjx5fpRtXbZniEExhWggBkXNjOxcPfo0aMJiH379oWpU6eGO+64Izlu\/jly5Eg4cOCAa2SawXgsAQmMSIB1dSdOnBgxjZH1JaCAqW\/fj6vlXFAuXLgwJO+lS5fCmTNnhoQT0N\/fH7CLFy9yqElAAhLIRIBrBteOTIknksi8pSSggCllt+Xr9PHjx8OcOXMa735ZsmRJePfdd0MckcnXO2uXgAQkIIE6EFDA1KGX29xGHp\/eu3dv2LJlS\/IiuylTpoTe3t4212JxEqgNARsqAQmMg4ACZhzQzBKSd8DwEjvMd8B4RkhAAhKQQLcJKGC6Tdz6JFA0AvojAQlIoIQEFDAl7DRdloAEJCABCdSdgAKm7mdA\/u3XAwlIQAISkMCYCShgxozMDBKQgAQkIAEJ5E1AAZN3D1i\/BCQgAQlIQAJjJqCAGTMyM0hAAhKQgAQkkDcBBUzePWD9EpCABCQgAQmMmYACZszIzCABCUhAAvkT0IO6E1DAVOQMmDdvXti\/f3\/yZtzDhw9n3pKnIghshgQkIAEJ1IiAAqZinb1jx47A23GzGGkr1nybI4GuEbAiCUggXwIKmHz5W7sEJCABCUhAAuMgoIAZB7QiZuFL0IsXL06+UYR\/cUpp7dq1yVejmSpiaoktcaTho4zkYV8rGwH9lYAEJFBvAgqYivb\/ww8\/HM6dO5cImmXLliWtXLduXejr6wvEJQH+SEACEpCABEpKQAFT0o4byW1GWKZPnx6OHz8eZs6cGWbNmpWIGUZpzp49G4gjzUhljBZnvAQkIAEJSCBPAgqYPOl3oe5p06aFqVOnhvPnz3ehNquQgAQkIAEJdIdASQVMd+CUtZb+\/v4wMDAQZsyYEe68884wadKk8MYbbyTNmTt3bmM0JgnwRwISkIAEJFBCAgqYEnbaaC6fOnUq7Ny5M9x1111h1apV4fTp02HXrl1h+\/btYcqUKaG3t3e0IoyXgAQkIIEqEqhQmxQwFerMdFMQLAsWLEjeCbN69eokiu3y5csDAicJ8EcCEpCABCRQUgIKmJJ23Ehus3B3z549gUeoR0pnnAQkIIEuE7A6CbSNgAKmbSiLU1BcuFscj\/REAhKQgAQk0F4CCpj28ixEaTwuzfteFi5cmDxGXQindEICRSCgDxKQQGUIKGAq05WfNoR3vMyZMyd53wvfO+INvGlLv43301zuSUACEpCABMpDQAFTnr7K7CkjMHwiYLgPOhJHmswFmrBdBCxHAhKQgATaREAB0yaQFiMBCUhAAhKQQPcIKGC6x7rrNW3atCnEqSOeSNp0+Zink3hKqevOWKEEJCABCUigjQQUMG2EWaSieGkd30DipXUXLlxIXNu2bVuyJSzZ8UcCEpCABCRQUgLdFDAlRVQ+t1nEO3369HDw4MHw\/vvvNxrAC+wII440jQh3JCABCUhAAiUjoIApWYfprgQkIAEJ1I2A7W1FQAHTikrJw3jCKL4H5gtf+EKjNYy6LF26NBBHmkaEOxKQgAQkIIGSEVDAlKzDsrq7cePGZAqpt7c3+YAjH3XcsmVLIl6Iy1qO6SQgAQlIQAJFJKCAKWKvtMmnrVu3Jh9zTL8PRvHSJrgWIwEJSEACuRJQwOSKvzOVM1XE23Z5dLq5BsKII01znMcSKCYBvZKABCQwlIACZigTQyQgAQlIQAISKDgBBUzBO2gs7sUX17HWZcqUKYF1L\/FFdnFL2Llz54KLeLOTNaUEJCABCRSPgAKmeH0ybo9Y38J6l3Xr1gVeXseHHDluttWrV4+7DjNKQAISkIAEikBAAVOEXhjRh7FHMrqyePHiwCLeseceW44VK1YE1tSwHVtOU0tAAhKQgATGT0ABM352hc8Zp5SYPmLxLsft\/BYS31RauXJlmDRpUuFZ6KAEJCABCVSLwKgCplrNrU9ruvEtpPvuuy9MnTo1XLp0qT5gbakEJCABCRSCgAKmEN3QXid4RJrvHfHdo059C4k6Fi5cGPbu3dte5y1NAhKQQDUI2IoOE1DAdBhwVYtftmxZOHnyZHjnnXdGbeLkyZMDNmpCE0hAAhJIEfC6kYLh7hACCpghSMofwCJevnfECEknvoXEgt0bbrghbNu2LROsRYsWBb7BNHv27EzpTSQBCbSBQAWKYJ0d148KNMUmdICAAqYDUItQJI9UM4XUiW8hLVmyJLz22mvh1KlTmZp65MiRcODAgczpMxVqIglIoPIEuMacOHGi8u20geMjoIAZH7dS5OIx6uZ3wCBsJuI8a19YX8ML8Xi6af369cnHItnypFOrsvv7+wN28eLFVtGGVZOArZLAhAlwzeDaMeGCLKCSBBQwlezWzjWK6SneMROF0ebNm5OX5rFFMHWuZkuWgAQkIAEJfEpAAfMpi0rtsU7l1VdfDYySNBsvnmMkpVINbm6MxxKQgAQkUGkCCpgKdi8L33jB3OnTp0McKUlvGUFhJKUdTd+1a1egPLbtKM8yJCABCUhAAlkIKGCyUBp7mlxzTJs2LXnB3PHjx3P1w8olIAEJSEACnSKggOkU2RzLZdHbwMBAjh5YtQQkIAEJSGA8BLLnUcBkZ1WalDx6yCPUvHvFtS6l6TYdlYAEJCCBMRBQwIwBVpmS8oZcPrK4ZcuWIQt5XcRbpp7UVwlIoJsErKs8BBQw5emrzJ7GRby8QC69eDfus+i2XYt4MztlQglIQAISkEAbCShg2gizKEXFRbxnz54tikv6IQEJZCJgIglIICsBBUxWUiVK5yLeEnWWrkpAAhKQwLgIKGDGha3YmVjEu3PnznDvvfcGF\/EWu6+K5p3+SEACEigLAQVMWXpqDH4iWtasWROuvvrq4CLeMYAzqQQkIAEJlIaAAqY0XZXdURboslA3Ltpt3hJHmuwldiul9UhAAhKQgASyEVDAZONU+FSMuvB49Nq1azP7SlryZM5gQglIQAISkEBBCChgUh3hrgQkIAEJSEAC5SCggClHP2X2ctWqVUNeXHf48OGWYaTNXLAJJSABCUhAAq0J5BKqgMkFe\/srZU0La1ua17uMdkye9ntjiRKQgAQkIIHOElDAdJavpUtAAhKQQKcJWH4tCShgatntNloCEpCABCRQbgIKmHL3n95LQAL5E9ADCUggBwIKmBygW6UEJCABCUhAAhMjoICZGD9zSyB\/AnogAQlIoIYEFDAV6XReZLd9+\/Ywc+bMirTIZkhAAhKQgASGJ6CAGZ5N6WKmT58eduzYEXjDbhedtyoJSEACEpBA1wkoYLqOvDMVxvfAHDp0KPCCOj4RwKhMZ2qzVAlIQAISkEC+BMovYPLlV7jaN27cmAiYgYGBsGXLlrBp06bC+ahDEpCABCQggYkSUMBMlGAB8586dSosX748mU665557hnxGwNGZ4H8SkIAEak+g7AAUMGXvwRb+M3WESGEqiSml5s8J8PkAppxaZDVIAhKQgAQkUAoCCphSdFN2J3kSiakjcqxbty4wpcS+JgEJSKBYBPRGAhMjoICZGL\/C5I6jLrfccksydeQoS2G6RkckIAEJSKADBBQwHYCaV5Hnzp1LFvBu3bo1LxesVwKlIaCjEpBAuQkoYMrdfw3vWdOyevXqwALeRqA7EpCABCQggYoSUMBUtGNtVtEJ6J8EJCABCUyEgAJmIvTMKwEJSEACEpBALgQUMLlgz79SPZCABCQgAYIrTqQAABAASURBVAmUmYACpsy9p+8SkIAEJCCBmhLIScDUlLbNrhwBnvzC5syZE7DKNdAGSUACEigoAQVMQTtGtyQgAQlIQAJDCBjQIKCAaaBwJyuB+NK8w4cPJ99Z2rNnT5g5c2bW7F1Pt3LlyoDde++9IVq7nPjBD34QsHaVZzkSkIAEJJCNgAImGydTXSGAUNmwYUPo6+sLfGOJ7y0R1dvby0aTgASqTcDWSaAwBBQwhemKcjjCi\/KWL1\/e+MYSxydPngxTpkwp7CjMzTffHLCvf\/3rIVq7aJ85cyZgd999d8DaVa7lSEACEpDAyAQUMCPzMbYNBCZPnhywNhRlEXUnYPtrRcDrRq26e8yNVcCMGZkZ0gRYD8PTN4zCMBqTjov7ixYtCkuXLg2zZ8+OQW4lIAEJjEqAKWuuH6MmNEEtCShgatnt7Wk0FxfWwwwMDIRt27YNW+iRI0fCgQMHcvtOU09PT+jp6QmHDh1qGGt4sGGdbh3RCP3lL38ZsN27dweMvxSxRgJ3JCCBCRPgj6ITJ05MuBwLqCYBBUw1+7XjrUK8PPvss0k9jz766IjipL+\/P2AXL15M0vsjAQlIIAsBrhlcO7KkNU39CChgytTnBfE1ipcLFy4EFvTyV1JBXGvpxv\/93\/8F7Lbbbgu3XbFXXnklYC0zZAh8\/fXXA\/b0008H7KqrrgpYhqwmkYAEJCCBNhD4TBvKsIiaEYiPTMdtzZpvcyUgAQlIoAAExiJgCuCuLuRNgEW706dPD9iOHTuSF9nxQrv9+\/cH4vL2r1X9PT2frIFJx126dClgLEDG0nHD7fPJgGgfffRRwHp6hpY9XH7DJSABCUigfQQUMO1jWYuSjh49GhYvXpy8xI4X2UUjjLhaQLCREpCABMZEwMSdIKCA6QRVy5SABCQgAQlIoKMEFDAdxWvhRSLw8ccfh2jRr6985SsBYxoJi+HpLeHYgw8+GKKl492XQNEJ6J8EqkhAAVPFXrVNEpCABCQggYoTUMBUvINt3qcEeno+WXDb09PTCLzxxhsD9s1vfjNg3\/ve90KzEY599atfDdEaBbiTgYBJJCABCbSfgAKm\/UwtUQISkIAEJCCBDhNQwHQYsMXnTyB6MGnSpBAthv3zn\/8MGC+hw\/7yl7+EaL\/73e8CxicCMNJFi\/l5nByLx24lIAEJSKA7BBQw3eFsLRKQgAQkIAEJtJGAAqaNMFsXZWgZCPz73\/8O2A033BCiffnLXw7Yv\/71r4C1agffasFaxRkmAQlIQAKdI6CA6RxbS5aABCQgAQlIYLwERsmngBkFkNESkIAEJCABCRSPgAKmeH2iRx0iEL9jxLZdVXzwwQcBa1d5liMBCRSGgI4UnIACpuAdpHsSkIAEJCABCQwloIAZysSQihLgcedoFW2izaoSAdsiAQmMSEABMyIeIyUgAQlIQAISKCIBBUwRe0WfOkLg\/PnzIVq7KuARaqxd5RWoHF2RgAQkUGgCCphCd4\/OSUACEpCABCTQioACphUVw\/InoAcSkIAEJCCBEQgoYEaAY1S1CKxcuTJEa1fL3n\/\/\/fD+ZWtXeZYjAQlIQALZCChgWnMyVAISkIAEJCCBAhNQwBS4c3StvQR+\/vOfh2jtKnnWrFkBa1d5liMBCUig3AS6570CpnusrUkCEpCABCQggTYRUMC0CaTF1JPAmTNnAlbP1ttqCRSPgB7Vh4ACpj59bUslIAEJSEAClSGggKlMV9qQ0Qh85jOfCdFGS5s1fvHixQHLmt50VSdg+yQggW4RUMB0i7T1SEACEpCABCTQNgIKmLahtCAJ5E9ADyQgAQnUhYACpi49bTvDI4880rB24fjNb34TsHaVZzkSkIAEJJCNgAImGydTZSJgIglIQAISkEB3CChgusPZWgpA4KOPPgrR2uXOY489FrB2lWc5EpCABCSQjUClBEy2JptKAhKQgAQkIIGyE1DAlL0H9T8zgRdeeCFEa8508803B+x\/\/\/tfiPbf\/\/43YIRjzXk4fvLJJwPGviYBCUigpARK6bYCppTdptMSkIAEJCCBehNQwNS7\/2vf+uuvvz5gf\/zjHwOWBhJfevf73\/8+YIzCREunc18CEpggAbNLYBwEFDDjgGYWCUhAAhKQgATyJaCAyZd\/aWvftGlTOHz4cGLsl7YhOi6BEGQgAQmUkIACpoSdlrfLK1asCHPmzAmbN29OjH3C8vZrtPo\/\/\/nPh2gx7ZtvvhmweNzT0xN6ej6xGBa3vLAuWgxzKwEJSEAC+RBQwOTDvdS13n777WFgYCAcO3Ys7Nq1K5w7dy4QVupG5em8dUtAAhKQwJgJKGDGjMwM1113Xbhw4UI4depUAwZhjYOC7rz33nshWm9vb+i9bNHVnp7Woy4xvnlLXiw+ct0c77EEJCABCXSWgAKms3zLUPq4fDx\/\/nwjX3q\/EZjamTx5csBSQe5KQAISGJWA141REdU6gQKm1t3fncYvWrQoLF26NMyePbs7FTbV8rOf\/SxgTzzxRIjGuh3s7bffDtjHH38csKasyWF8nPqzn\/1siJZEXP6J5cXt5SD\/SUACbSIwc+bMwPUj+J8EWhDIX8C0cMqg4hNITxml91t5fuTIkXDgwIFBU06t0hkmAQlIIE2AaeoTJ06kg9yXQIOAAqaBwp2sBFpNGbUKi+X19\/cH7OLFizHIrQQkIIFRCXDN4NoxasKaJqh7sxUwdT8DxtH+N954I0yfPj3w6DTGPmHjKKorWfr6+gLWqrJbb701YD09nyzi\/eijj0K0v\/3tbwHr6fkkbtKkSSFaq7IMk4AEJCCB7hFQwHSPdWVq4tFpBMH69esDxj5hlWmgDZGABDIQMIkE8iWggMmXf2lr37hxY5g\/f35i7Je1IcePHw9YXIT7\/e9\/P0T70Y9+FLAnn3wyYH\/4wx9CtLK2V78lIAEJVIWAAqYqPWk7JFAzAjZXAhKoNwEFTL37v7atZ9oLe+WVVwKWBcTOnTtDtCzpTSMBCUhAAp0joIDpHFtLrjQBGycBCUhAAnkSUMDkSd+6JSABCUhAAhIYFwEFzLiw5Z9JDyQgAQlIQAJ1JqCAqXPv23YJSEACEpBASQmMU8CUtLW6LQEJSEACEpBAJQgoYCrRjTZCAhKQgARKQUAn20ZAAdM2lBYkAQlIQAISkEC3CChgukXaeiQgAQnkT0APJFAZAgqYynSlDZGABCQgAQnUh4ACpj59bUslkD8BPZCABCTQJgIKmDaBtBgJSEACEpCABLpHQAHTPdbWlD8BPZCABCQggYoQUMBUpCNthgQkIAEJSKBOBBQw3ext65KABCQgAQlIoC0EFDBtwWghEpCABCQgAQl0ikCrchUwragYJgEJSEACEpBAoQkoYArdPTonAQlIQAL5E9CDIhJQwBSxV\/RJAhKQgAQkIIERCShgRsRjpAQkIIH8CeiBBCQwlIACZigTQyQgAQlIQAISKDgBBUzBO0j3JJA\/AT2QgAQkUDwCCpji9YkeSUACEpCABCQwCgEFzCiAjM6fgB5IQAISkIAEmgkoYJqJeCwBCUhAAhKQQOEJKGBG7SITSEACEpCABCRQNAIKmKL1iP5IQAISkIAEqkCgw21QwHQYsMVLQAISkIAEJNB+AgqY9jO1RAlIQAISyJ+AHlScgAKm4h1s8yQgAQlIQAJVJKCAqWKv2iYJSCB\/AnogAQl0lIACpqN4LVwCEpCABCQggU4QUMB0gqplSiB\/AnogAQlIoNIEFDCV7l4bJwEJSEACEqgmAQVMNfu1o62aN29e2L9\/fzh8+HBie\/bsCTNnzhxcp0cSkIAEJCCBDhJQwHQQbhWLRqhs2LAh9PX1hfnz54dVq1Ylzezt7U22\/khAAhKQgAS6QaCqAqYb7GpZx6lTp8Ly5cvDxo0bk\/ZzfPLkyTBlypTKjMJMnjw5zJ49O7BNGlmSH\/wtm99l9JnTQb+hoEkgXwIKmHz516J2LvZls1tvvTURMPo9ueMcZN15xunzuGy8a3GRLFQjy+OMAqY8fVVIT1kPM2fOnMAoDKMxaSfffvvtZKpp0aJFYenSpaUx\/KUdbPW7s\/0GY1l3lnH6HC4jb3zu7+8PXE84VzQJRAIKmEjC7ZgJxPUwAwMDYdu2bUPyc8F56qmnwiOPPKLJwHPAcyDTOdDqevHQQw8Nub4YIAEFjOfAiARWrFgRXn311eRpI546Wrt2bZIe8fLss88m+48++mhoHn1JIi7\/IGJY8Kv1JaNRcpCD58DYzwGuI5cvJ\/6TwCACCphBODxoJrBr166wYMGC5IkjnjraunVrslgX8XLhwoVkQe9w4qW5LI8lUHwCeigBCZSFgAKmLD1VID\/jI9NxWyDXdEUCEpCABGpCQAFTk45uVzNZtDt9+vSA7dixozG1xIvtiGtXPXUtx3ZLQAISkEA2AgqYbJxMdYXA0aNHw+LFixtTSkwrYYQRdyWZGwlIQAISkEBHCShgOoq3bIXrrwQkIAEJSKAcBBQw5ein0nrJtBLTSzzBhJXhu0nbt29vTI3Fp66K3AHNT4rhf5H9beUbnDlPOF9axRctbNOmTY1zpAznNPw4L\/h\/EGOfsCIbPsI57SPnB+cJbWDLcTre\/XoRKJSAqRf66reWR63L9t0kbqSs71m3bl1gjQ8vASvyRRLf1qxZE3bv3p1M6+E3\/jdf+It8ttEGOBfZx7RvnCN33XVX2Lx5c8Kcp\/GKvqCd84HPffDtsjKcI4iXW265JY092X\/44YfDuXPnEu5sOU4i\/KklAQVMLbu9O43m8eqyfTdp7ty5yQWS9Twvv\/xy4CV9d955Z3eAjaMW\/GT9EY+3k51jLuzXXXcdh6WwZcuWhf\/85z+l8BUnOUeOHDkSeMUAx6tXrw4Y+0U1zgeEFv9PFvkcQcwysnLNNdeEv\/\/974NwEoc4P378eBK+b9++QDrCk4B6\/9Sy9QqYWna7jW5FgBEj\/ko9f\/78oOgZM2YMOvagfQSY\/rrhhhvCoUOH2ldoB0viZslN9OzZsx2spf1Fc05zbnOOxzZEIdD+2iZW4gsvvBC+853vhA8\/\/HBQQTfeeGNy\/M477yRbfiZNmhRiOMdavQgoYOrV37m2lgvncN9NytWxpsrjzYm\/VvmrtSm60IcIgptuuikU9ebUDG\/JkiXhtddeCxcvXmyOKuzxpUuXkr\/8X73yhuoyrIHh6\/EHDx5MpkWfeeaZgEiIo3ZtAd2mQhgdiiNbrYqE\/ZkzZ5IothwnB\/7UkoACppbd3v1G85cf62GYkmn13aTue1S9GhGIrIc5ffp0KOLNqZk4a0kIK4Ov+BmNv\/pnz54dHnjggcCaEsJ7e3vZFNZYU7Jw4cLEX\/xeuXJlYF1MYR3WMQlkIKCAyQDJJNkIcEHk6QCMeWxuqOREvPDpAfZH+m4S8UWwOGWE3wy7F8Gn0XyANR\/OZP1L0ddj0BbY3n333YF1DBxP0LqendEMRugw9plWog+67kiGCvEL\/\/ATfzH2GQ0lLkPmVMsRAAAGp0lEQVQRhUmCeIxTRmw5LoxzOtJ1AgqYriOvboUMU\/NSO4yFpQwHc6NCvDAVw4JeLp5FJYBv+NnsX5xSag4vyjE3IcQLHwksg3iB2x133JG8zXn9+vXJ48iMZCAWmd5gGow0RbT+\/v5kYXezb4wsEtcc7nH7CLSaMmIKifD21WJJZSKggClTb5XQ1zi0HrdFbwJrR+Jfpvfdd1+YOnVqeP3110d2O8dYBCJTc4y8ICBzdGVMVbPOYcGCBcnjsAheHllHPNIW4sZUWBcTI3JPnjwZFl6ejoE9xj5hxHXRlcxV8YcE5wd+4i\/GPmHEZS4o54T4+u677wbWTeEKW44J51irHwEFTP36vGstZmSAoWuMGxRTS1h6eqlrzmSsiPUYXNi3bNmSrBfYu3dvKPIFkpEMHiXlnRmwjVaGhaUZu6RwyRCKCBbOaQzhRVjhHE05FP+AwF8Mn8syWpdqRnjuueeSkTvOc64rHKfj3a8XAQVM+fu7sC3gxs9UEn9hp40w4orqOBf26C+Cpqh+4hejFemRjOh30afr8D1tcC76eZH2F8ESWXO+pOOKuM\/oEOdEWXyO\/sI5zZPrBucJ7WDLcTre\/XoRUMDUq79trQQkIAEJSKASBCYuYCqBwUZIQAISkIAEJFAmAgqYMvWWvkpAAhKQQGUI2JCJEVDATIyfuSUgAQlIQAISyIGAAiYH6FYpAQlIIH8CeiCBchNQwJS7\/\/ReAhKQgAQkUEsCCphadruNlsAnBHipGe+M4cOEzW\/AjXHEs\/9Jjk9\/05+OiN81+jR29L0sKaj329\/+dpakY05De2k37xThW0FjLsAMEpBArgQUMLnit3IJ5EuA923wfSreaMoH\/hAM0SNefsabiHm9P+lieHrLS\/\/4DADvcUmHt2MfX\/gMBS\/pa0d5zWXEd+i89dZbzVEeS0ACJSCggClBJ+liJwhYZiSAONm5c2fgjb4PPfRQEsyICsKh6G8iTpz1RwISqCUBBUwtu91GS2AwAUYjjhw5Eu66666AeFm6dGk4dOhQGMvIClNKTDf95Cc\/ST7QGKdm+KQEn4\/gGKP8WDujLOQhHCMd6Qln9IXXxd9zzz2BNISRj+ke0mJMATEVRDj59u3bF374wx8m9ceyqI+00chPek0CEig3AQVMTv1ntRIoGoFt27YFppKYEhoYGAgcj9VHBMef\/\/zn5CONmzdvDjfddFN46qmnwuOPP56EIYoQR4gN7Pnnnw98V4hXw2N9fX1J+mnTpgWmtpiiIg+vwccXhAxb0mK7d+8OjzzySIgiZtKkSeGLX\/xi8h0rXjV\/4403BurDF9KvW7cu+ZYOooZyNAlIoLwEFDDl7Ts9l0BbCTCVhJigULYcsz8W4yOBL730UpLl2LFjiSBClMRv1pw9ezaJ4+fOO+8MzUIJ0UTYsmXLSDLI+HDlVVddlXzQL0YwQnT69OnGF4oJT\/t+7bXXBkQN4Rh+IGzIx7EmAQmUjkDDYQVMA4U7Eqg3AUYxmEJ67733kqkkjsdKBPHR39+fKduMGTOS0ZAdO3YkUz5M8bDPKE6rAhAjV199ddiyZUsjPXlYq5NOnxZJL7\/8ciKi1q9fn+Rx+ihNyn0JlJuAAqbc\/af3EmgLAaZz1qxZE05fHs1gSoappOanktpSUaqQ6667LjBFxJQV0ztpa\/4KMdkQPIzwrFu3LpmOSqcf7ovQjCIx\/URaxBFiB9GjkIGoNi4CZioMAQVMYbpCRySQH4GHH344qfy5554L3PTjU0k8Sp1EdODn\/Pnzgce0We+SpXhGVpgOYl1LlvTNaZg2ikKGUR5EW3MajyUggfIQUMCUp6\/0VAIdIcCCVkYm0o9Mx6eSCCe+ExXHtTJRPFEH01Y8WUSdCClGXBipIS5OB6VHhhAhPG3EE1CkaTbKoTzKjXFz585NRn5YDxPDSrTVVQlI4AoBBcwVEG4kUEcC3OCZwuFJH0Yo0gyYxuElb\/fff3\/jKZ90\/ET3ERA8ncRoCNM6GGtVeLIo+nL8+PGAiEKkMFLDk0nUy3QQ6VkPwyJhfCW82SiHx8Mpl\/TYlClTQidHlpp98FgCEugMAQVMZ7haqgRKQYAbPNMqwwkA1pYsWLAgMCKTNGiEH8pgvQkjJyRjyzHhHGPUx1NAiBeO2XKMD9FIQxzGPuGkIW0sk7BosXziSUce8kYjPqZli0+UE+PdSkAC5SSggClnv+m1BCQgAQlIoNYEFDC17v7SNV6HC0aA6R+mc5iKKphro7rDuhjWxzBFNWpiE0hAAoUj8P8AAAD\/\/0j+SW4AAAAGSURBVAMAjdaJi7B+NaAAAAAASUVORK5CYII=","height":337,"width":560}}
%---
