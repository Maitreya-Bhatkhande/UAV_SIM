%% Setup
clear; close all; clc;
set(0,'DefaultFigureWindowStyle','normal');

scenario = buildMaze();

plat = uavPlatform("UAV",scenario,"ReferenceFrame","ENU", ...
    "InitialPosition",[0 0.5 1],"InitialOrientation",eul2quat([0 0 0]));
updateMesh(plat,"quadrotor",{2.5},[1 0 0],[0 0 0],eul2quat([0 0 0]));

lidarModel = uavLidarPointCloudGenerator("AzimuthResolution",1, ...
    "ElevationLimits",[0 0],"MaxRange",20,"UpdateRate",5,"HasOrganizedOutput",true);
lidar = uavSensor("Lidar",plat,lidarModel,"MountingLocation",[0 0 0]);

%% 3D scene window
figure(1);
[ax] = show3D(scenario);
axis(ax,'equal');
xlim(ax,[-3 10]); ylim(ax,[-3 10]); zlim(ax,[0 4]);
view(ax,45,30);
hold(ax,'on');
wallPatches = findobj(ax,'Type','Patch');
set(wallPatches,'FaceAlpha',0.3);

setup(scenario);

%% 2D live map window
figure(2); %[output:95574b23]
mapAx = axes; %[output:95574b23]
xlim(mapAx,[-2 10]); ylim(mapAx,[-2 10]); %[output:95574b23]
title(mapAx,'Live 2D Occupancy Map'); %[output:95574b23]

%% State — ALL initialized once, before the loop
pos = [0 0.5 1];
posHistory = pos;
scanList = {};
poseList = [];
%% Autonomous exploration state
currentTarget = [];
targetReachedThresh = 0.15;
noFrontierCount = 0;
missionComplete = false;
bootstrapDone = false;
bootstrapTarget = [0 2.5];   % a fixed nudge forward into the corridor

%% Main loop
%% Main loop
for step = 1:3000 %[output:group:91ba0ca1]
    if missionComplete
        break;
    end

    %% Movement — bootstrap first, then autonomous frontier-following
    if ~bootstrapDone
        dir = bootstrapTarget - pos(1:2);
        distToTarget = norm(dir);
        if distToTarget < targetReachedThresh
            bootstrapDone = true;
        else
            pos(1:2) = pos(1:2) + 0.05 * dir/distToTarget;
        end
    elseif ~isempty(currentTarget)
        dir = currentTarget - pos(1:2);
        distToTarget = norm(dir);
        if distToTarget < targetReachedThresh
            currentTarget = [];
        else
            pos(1:2) = pos(1:2) + 0.05 * dir/distToTarget;
        end
    end
    posHistory(end+1,:) = pos;

    move(plat, [pos 0 0 0  0 0 0  eul2quat([0 0 0]) 0 0 0]);
    advance(scenario);
    updateSensors(scenario);

    [isUpdated, sampleTime, ptCloud] = read(lidar);
    if isUpdated
        [ranges,angles] = pointCloudToScan(ptCloud);
        scan = lidarScan(double(ranges),double(angles));
        scanList{end+1} = scan;
        poseList(end+1,:) = [pos(1) pos(2) 0];
    end

    if numel(scanList) > 0 && mod(numel(scanList),10) == 0
        liveMap = buildMap(scanList, poseList, 10, 6);
        cla(mapAx);
        show(liveMap,'Parent',mapAx); %[output:95574b23]
        xlim(mapAx,[-2 10]); ylim(mapAx,[-2 10]);
        title(mapAx, sprintf('Live Occupancy Map (%d scans)',numel(scanList)));

        if bootstrapDone && numel(scanList) >= 30 && isempty(currentTarget)
            frontierMask = detectFrontiers(liveMap); %[output:6c923ce3] %[output:188b138e] %[output:8ce1f408] %[output:8b24968f] %[output:8b692f51] %[output:42f45f85] %[output:1a60ed58] %[output:1067cbee] %[output:7613bc76] %[output:29b56d65] %[output:78c324ab] %[output:7c0cdd24] %[output:76e29847] %[output:5fc619f4] %[output:67ae74ab] %[output:56614074] %[output:8846cbaf] %[output:3c64f69c] %[output:4ff3dc47] %[output:216d1806] %[output:00e596b8] %[output:39b6359c] %[output:462f8185] %[output:22fe35e0] %[output:368448ba] %[output:4d8cfe57] %[output:92738da0] %[output:337bd168] %[output:01d082aa] %[output:60ba9693] %[output:25eefa3d]
            frontierCentroids = clusterFrontiers(frontierMask);
            fprintf("Frontier candidates found: %d\n", size(frontierCentroids,1)); %[output:5664d713] %[output:4eab4f20] %[output:9e0c5df0] %[output:7830d4de] %[output:16dae237] %[output:7d366c6f] %[output:94685438] %[output:66ad90b1] %[output:86a9389b] %[output:40543d9e] %[output:712de69b] %[output:608ffbe2] %[output:423da240] %[output:44e6b0df] %[output:99236957] %[output:7c230872] %[output:93df0719] %[output:8ede2b63] %[output:12184532] %[output:90bd947a] %[output:1e3056db] %[output:7478cae9] %[output:2116cf77] %[output:2e014478] %[output:171ecbc4] %[output:9ed489c8] %[output:30b167bb] %[output:25682c6c] %[output:25c33a33] %[output:225f488c] %[output:0c153430]
            bestFrontier = selectFrontier(liveMap, frontierCentroids, pos(1:2)); %[output:5525e5bf] %[output:542ddc08] %[output:74810e84] %[output:72411daf] %[output:5c304ea3] %[output:054068b9] %[output:310f4956] %[output:3101f495] %[output:54469f02] %[output:9d45ad5f] %[output:88dd3c98] %[output:1a30ea59] %[output:41f48588] %[output:1fce6472] %[output:1d554454] %[output:822f1794] %[output:907ef0b9] %[output:5df347d1] %[output:5ef75461] %[output:156f771f] %[output:8463c10d] %[output:55c0fa50] %[output:80d3275b] %[output:2cd8131d] %[output:6e5293c6] %[output:445efd5c] %[output:3e7cfeb5] %[output:9a51a3f1] %[output:454ae1f3] %[output:2d82e163] %[output:339c2e79]

            if isempty(bestFrontier)
                noFrontierCount = noFrontierCount + 1;
                if noFrontierCount > 15
                    disp("Exploration complete — no frontiers remaining.");
                    missionComplete = true;
                end
            else
                noFrontierCount = 0;
                currentTarget = bestFrontier(1:2);
                plot(mapAx, currentTarget(1), currentTarget(2), 'b*','MarkerSize',14);
            end
        end
        drawnow limitrate
    end

    plot3(ax, posHistory(:,1), posHistory(:,2), posHistory(:,3), 'r-','LineWidth',1.5);
    show3D(scenario,"Time",sampleTime,"FastUpdate",true,"Parent",ax);
    drawnow limitrate
end %[output:group:91ba0ca1]

%% Local functions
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
%[output:95574b23]
%   data: {"dataType":"image","outputData":{"dataUri":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAjAAAAFRCAYAAABqsZcNAAAQAElEQVR4Aeydf6hW933HPzfrpJtORtrZ6CSJLM3+mIPNmBjDiAFxFO0caDAgDAOZpcRZFET7R2C3mwwMAWXOIo2DyuAOXRQaqnSVQBJG1cRo\/tjK1jo0m6i5y7ruTrfUtM18nfq9Pffxufeee+\/zPOfH85J8nnPO9+fn+\/qenPO+3+\/3nHPPvffe+7EmA88BzwHPAc8BzwHPgTqdA\/eE\/yQgAQlIQAISmCIBk5dNQAFTdg9YvwQkIAEJSEACUyaggJkyMjNIQAISKJ+AHkig3wkoYPr9DLD9EpCABCQggRoSUMDUsNN0WQLlE9ADCUhAAuUSUMCUy9\/aJSABCUhAAhKYBgEFzDSgmaV8AnogAQlIQAL9TUAB09\/937jWHz58OE6fPh1bt24dt21F0oybeQoRGzZsiDfeeCPzB5+wY8eOxaJFi6ZQSn8nbWWY79dly5bFqVOnRvnu2bOnq7Aon\/7Ep3xFyQ98YT8fh7\/0ezKO8\/F126ftMIBF3XzX3+YRUMBMq0\/NJIGJCXCB3759e8yaNWtMwgULFsTXv\/714EYwJsKDQgSWLl06mu6BBx64i+9oZId3ECZLliyJy5cvx9GjR8eU\/vzzz8ecOXPGhHFAHz\/99NPsjhrHhI8G1GyHtsMAFjCpmfu62zACCpiGdajNmZzApk2bYvny5bF\/\/\/7JE08jBTeoxx9\/PMv55ptvZnVR38aNG+Pq1avZTfeZZ55xJCYjVOznxo0bcevWrUwopBGsRx55JGNZrISZpVq3bl1W97lz50YLwg9G1B5++OHRsPzOmjVrMv\/SOcAWQUt4Pl3d9mGAYINJ3XzX3woQ6KALCpgOwrSoehDITyExpM\/wPmHJe\/6yZDqAoXLECOGMqJAuGfkIb2fpxvq9730vdu3aNZrk0qVL8eKLLwY3409\/+tPx6KOPjsZRfyqbbWv5HBOejPQpM\/uEkyaFJX\/ZEpbSfOUrXxkz7ZLPk27IlJWMGzTh+TK+\/OUvB+EpDWUTn4wyUxzbFA9LmJI3lcmWY8KJT2W0bhEveW7ke+ihhzJRw4hAPj3lUB51J0scUt\/Sv7BI8RwTly8n7efrev\/997Ngwl566aVgRA2\/8C+LuPNDPDd5wt95550slC3HhBOfBeZ+CINF8oltYpeStbaN9ORL8a3sKYMw4lNe8tCHxGGwIo40GOkJT9YaDwPaAf983eTVJNBLAgqYXtK2rsoReOuttzJBwY0o3cAee+yx7K9tbowMmXPze\/LJJ8f4zmgKF\/oxgbcPuKBzYb+9G\/ylyjZvZ8+eHR2FQegQx02q9a\/4fPnUwzFpk5GefOm46Pb3f\/\/3s7al9JRL+RwPDg5mN2T2k8Hli1\/8YjrMtn\/4h384Jh2+pDLYUmaW8M4P8fj69ttvxwcffBB58YaI45hw4u9kuWvz4Ycfxr\/+679mIxqf+cxnYt68eTF37tysvP\/4j\/8YTU8fbt68OUs3Gnh7hxGx\/E0aEQGL21HZfxzv3r07yJ8F5H5SXdy033vvvVxMxNDQULz88stjwjhol4e8lIHfxJMuGedNEkQpjC3sOP\/Yx\/8tW7aMaRv9Qz7yE88UFWnztnbt2jHtIg99mNIwKpRGBNv1H\/EwTWwmakcqs8JbXWsQAQVMgzrTpkydQBIU3MAQLpSQ1lkgQLhoM9\/PjWfv3r3ZdBBbjp966qlpTQNdv36dajLjpvPggw9mIwmUy1QTN0Ui8YMbE\/VwzBQE8du2bbtLdBFfxJjCQmBQDiNE5KF86klTa8Rh1Ef8fffdx2bUUhmUwz4RCxcuzFhQFsfkpYy8r9y0L168mN2Ak3hjyw2ScEaoyDuepbrgQl\/RZ4x+\/N\/\/\/d9oFvpz1apVWT9Rf\/KROhA+owlv77T6SHntpkXSWpuRkZEYHh6+nTMCX9evX9\/xaUjOq3Qe4D+WRvGYeqId9BvhqW0IQIQgYnvFihWjbU\/syUMbMsfv\/HCOUQZbglpFVaqDNBhMYUtaGMCiXbnEaxLoFQEFTK9IW09lCZw4cSITENwYESz8hcqNkdEZLvxcqDEW5TKszpbj1ot+0QbmBQE3VcpKoz2UwdocbhoICm761IM\/x48fJzq4kXBDwdjPAgv+vP7669nNl+Sp3ZRPPYRh\/MVPO1tHnYjDktjgJs4+YRhlUNZEvqZpFEapYM2WmzbhlDGRXbhwIRNuCI3PfvazWVJEZrbT8oMgY6qEGzT92RKdlZPnef78+SxJvm+ygNs\/qY9u7878v3FKSCw5Fzi\/4J+fuqE9tBtW9BvFkAcRhWhBvBCGwZUpsX379o0ZbSMOo384t9lnyzH7WDpm5AcfMEbPiGs1fIVNa7jHEugVAQVMr0hbT2UJMHXBFAY3utWrV2cXff7an6o4oIHcVNJNHUFEWN64uVAPN6IiN+183sn2GQVJadrdiFPceFtuVNywrly5kv0VzwhFu7TEtwsvEpZYM2oAa7awJ3yy\/D\/84Q+Dv\/zhx4gDDFmPkc8HX27eX\/va17L1RmmUIp+mF\/vtRimSGKYNxLf6wUgLwjVxRyAgZuiX1rTtjhnNQ\/Ts3LkzvvCFL0QagWlNO179pOOcRxjn8yJmKJfySaNJoCoEFDBV6Qn9KI1AEh38hcu6CG6M6a\/cNN9PWOvQPhd6LvitjiNMSM+FP3\/z4a9obi7Uk27a3IBJyzRSukGwDgEhwQjCL\/7iL2Y3bfKk6Y10k269qSTRQjw3+Va\/IiKY4sEP4tL0DTe03\/md34kHH3wwG5ngr3DiU3nsFzFuypQ1ka+JNTdnWLNF8BE+WR2UT9qULjFMx2xhRP1JgKZRIeLyRhrSEgYPRoLYz0\/vcYylPmK\/qNEeRjZoH5zJx5ZjwoknrJ0lIcP5xrlBX9IO8pGfqSTy4TfnCOcK5wzhxMOI8pNgIu1UjfOa8xtBxXQS5eJ\/vhx8g00+zH0J9JKAAqaXtK2rZwT4y5sLe974y5ybezsnkuggLn9j5ELO9AIXcP4azpeXFyfkS8Zw\/pkzZ7JDREzKk6YzuPAfOXIkm8oh7eXLl7N1Ial8fCczN6J\/+Id\/CKZ9OGZKh7LS1EDyM910U10pnjytxs0QPyiH8oin\/HfffTebRuPGTn7iKY\/4osZNk7JIT9mUQVmUmXwlLs8aFhwTXsTyoz\/c0Kkzny\/F43u+\/nyatJ98hAdcKC9NK6U0bJOIZXoMIUFYEUvTW6ketrQ3ieN8GZyXnJ\/4nIzzgfMuiTHykT+1Le83ojOdB9RDGSl\/vp7J9tP0IfmTUR\/1pn6CASwIg81kZRovgW4RUMB0i6zl3k2gwiFJSOAiwiF\/Y+Qv4jSsTzzGX6WsUWG\/nZEn\/QWdj+dm9Oyzz455GRrlUF4+HfVRBmGsieFmxX4yytmxY0cmgkiXz0\/ceFMy3\/jGN7KnoFI5lEv5CLVXX301BWcjMfjPTZ2bOzfY0cgJdiiLMvNJ8Cf5SniedV7YEDeZcaPGJ9IlgcB+MurPs2A\/+ZOf0qMMwrkJk5fjF154IVtfxHHeGPlhZAkxwahGPm6ifXyhjnyaV155ZUzfpzj4M+0DqxTGluPBwUF2s3wHDhzIhGYWcPsn7\/fBgwfH9C3nEIbfraMnt7O2\/Y9zqdVnEub9hgFlwgQ2xGsSKIOAAqYM6tbZNQKIAYa92xlD4twoUhpuMHlHUjgX8Xw4+4TlyyQt4RMZN2oWWObzsegyL45SfsrLp6O+FMcWX\/PxreXk8xP3pS99KVvH0lrOzZs3g\/hUFuVSPsZ+CocV\/rPFxuNG+eRhSxlYvhziqK9dm0nbKhYJyxs+wDCVgR\/4Q7nUQ1rq5pgtx3kW7JOOePaJT4YYomziKJOyU1x+i+\/4yU273aLV5GO7MlLd1IFxnC87v089tJN0yTgmPKVLdaX4fJ2kI32KgwfGMduUlzSkpUzaTBkY+4ThI3nyRhhxGAxgAZNUDuGaBHpNoJ8ETK\/ZNqK+NM\/OHHu+QfmhZvbzce5LYCICrPVhvQ2jH2laYqL0VYhjaonRjvwoThX8KsMHGMACJmXUb50SSAQUMImE27sIIF54SRZTCPlIbkC8G4UpBox9wvJp3JdAOwKsG0prM\/LTEu3SVimM0QnWQiG8+vlcp+0wgAVMqtRH+tJNAtUsWwFTzX4p3SsuVF\/\/+tczP\/hrK9u588N8OvPfrLNgWJp5esLuRLupIAGmT5gSyE8FlOFm8qMsX7jpMl2CsT8VBkzDMOXEOT+VfE1KS9thAIsmtcu21JOAAqae\/dZ1r\/\/7v\/87\/uIv\/iJ7l0ZrZTxei6jJz38T1prOYwlIQAKdIGAZEmhHQAHTjoph8fd\/\/\/eZjYciPbJJfH6f47zNnz8\/NBl4DngOzOQcyF9T3JdAIqCASSTcdpwAFyweTWWxn3Y8ZFBXBvpd9rnL4+NcTzp+kbLAWhNQwNS6+8pzPj9llN\/Pe8QFhwW+u3fvji1bttTGDh06lDVDv7vfZ7LuPuP8\/3t15I3PXEey\/yn9kUCOgAImB8PdYgTaTRm1C0ul8cRCnezkyZPBRZM3n1bB76I+1NHvOvpMf+j3+YBDL+zChQvpUuJWAmMIKGDG4PCgCAHe3cGj1TyphLFPWJG8dUhz7dq1+Ou\/\/us6uDrGxzr6XUefga7fUNAkUC4BBUy5\/GtQ+90u8iglf3nxPg+MfcLuTmmIBCQgAQlIoDsEFDDd4dqYUnlXBu\/MaH1\/CO+B4F0eGPuNabANkYAEJCCBWhCovICpBUWdlIAEJCABCUigpwQUMD3FbWUSkIAEJCCBnhBofCUKmMZ3sQ2UgAQkIAEJNI+AAqZ5fWqLJCABCZRPQA8k0GUCCpguA7Z4CUhAAhKQgAQ6T0AB03mmligBCZRPQA8kIIGGE1DANLyDbZ4EJCABCUigiQQUME3sVdtUPgE9kIAEJCCBrhJQwHQVr4VLQAISkIAEJNANAgqYblAtv0w9kIAEJCABCTSagAKm0d1r4yQgAQlIQALNJNAdAdNMVrZKAhKQgAQkIIGKEFDAVKQjdEMCEpCABCQggeIEFDDFWZlSAhKQgAQkIIGKEFDAVKQjdEMCEpBA+QT0QAL1IaCAqU9f6akEJCABCUhAAncIKGDugHAjAQmUT0APJCABCRQloIApSsp0EpCABCQgAQlUhoACpjJdoSPlE9ADCUhAAhKoCwEFTF16Sj8lIAEJSEACEhgloIAZRVH+jh5IQAISkIAEJFCMgAKmGCdTSUACEpCABCRQIQI5AVMhr3RFAhKQgAQkIAEJTEBAATMBHKMkIAEJSEACkxIwQSkEFDClYLdSCUhAAhKQgARmQkABMxN65pWABCRQPgE9kEBfElDA9GW322gJSEACEpBAvQkoYOrdf3ovgfIJ6IEEJCCBEggoYEqAbpUSkIAEJCABCcyMgAJmZvzMXT4BPZCABCQggT4koIDpw063yRKQgAQkIIG6E1DAzLQHzS8BCUhAAhKQQM8JKGB6jtwKJSABCUhAAhKYKQEFzEwJml8C8N5c2AAAEABJREFUEpCABCQggZ4TUMD0HLkVSkACEpBA+QT0oO4EFDB178GS\/N+zZ0+cPn06s2PHjsWiRYtK8sRqJSABCUigHwkoYPqx12fY5q1bt8aSJUti27ZtsXHjxqy0wcHBbOuPBCRQjICpJCCBmRFQwMyMX1\/mXrhwYYyMjMTw8HBcunQpLl68GHPmzHEUpi\/PBhstAQlIoBwCCphyuNe61itXrsTcuXNj3rx5mWh56KGHMhGDmGnXsPnz5wfWLs6wsghYrwSqT8DrRvX7qEwPFTBl0q9p3fv374+XX345XnzxxRgaGorXX389du3aNW5rDhw4EMePH4\/nnntu3DRGSEACEmglsHr16uD6Ef6TQBsCCpg2UAyamAALeDdv3hw7d+6M5cuXx9KlS+Pw4cPjZtq9e3ds2bIlTp48OZrGHQlIQAKTEeCacejQocmSGd+nBBQwfdrx0202TxsxZXT+\/Pk4e\/ZsVsyJEydiwYIFsWHDhuy49Ye02LVr11qjPJaABCQwLgGuGRcuXBg33oj+JtCnAqa\/O93WS0ACEpCABOpOQAFT9x7ssf8s1OWpIx6jXrZsWVb7mjVrsqeS3n777ezYHwlIQAISaCiBCjVLAVOhzqiLKyzYvXr1auzbty97kR2PUO\/YsSN7pLoubdBPCUhAAhKoNwEFTL37rzTvN23alC3gZRHv+vXrFS+l9YQVS6CvCNhYCYwSUMCMonBHAhKQgAQkIIG6EFDA1KWn9FMCEiifgB5IQAKVIaCAqUxX6IgEJCABCUhAAkUJKGCKkjKdBMonoAcSkIAEJHCHgALmDgg33SPw7LPPxpe+9CVNBo06B1atWtW9\/2ksWQISmJSAAmZSRCYYJeCOBCQgAQlIoCIEFDAV6QjdkIAEJCABCUigOIE6CZjirTKlBCQgAQlIQAKNJqCAaXT32jgJSEACEpBAMwkoYJrZr7ZKAhKQgAQk0GgCCphGd6+Nk4AEJFA+AT2QQDcIKGC6QdUyJSABCUhAAhLoKgEFTFfxWrgEJFA+AT2QgASaSEAB08RetU0SkIAEJCCBhhNQwDS8g21e+QT0QAISkIAEOk9AAdN5ppYoAQlIQAISkECXCShgugy4\/OL1QAISkIAEJNA8AgqY5vWpLZKABCQgAQk0nkDXBUzjCdpACUhAAhKQgAR6TkAB03PkVigBCUhAAhKYlIAJJiGggJkEkNESkIAEJCABCVSPgAKmen2iRxKQgATKJ6AHEqg4AQVMxTtI9yQgAQlIQAISuJuAAuZuJoZIQALlE9ADCUhAAhMSUMBMiMdICUhAAhKQgASqSEABU8Ve0afyCeiBBCQgAQlUmoACptLdo3MSkIAEJCABCbQjoIBpR6X8MD2QgAQkIAEJSGACAgqYCeAYJQEJSEACEpBANQm0FzDV9FWvJCABCUhAAhKQQEZAAZNh8EcCEpCABCQwcwKW0DsCCpjesbYmCUhAAhKQgAQ6REAB0yGQFiMBCUigfAJ6IIH+IaCA6Z++tqUSkIAEJCCBxhBQwDSmK3vbkK1bt8bp06czO3XqVCxbtqy3DlhbJQnolAQkIIFeEVDA9Ip0g+rZsGFDPP300zE0NBTLly+P8+fPx86dO2PRokUNaqVNkYAEJCCBKhNQwFS5dyrq2yOPPBKXL1+O\/fv3Zx7u2rUr1q9fH5cuXcqOy\/uxZglIQAIS6BcCCph+6ekOtZNRloceeiiuX7\/eoRItRgISkIAEJDB1AgqYqTMbN0c\/RXz44YfB2hfWwbCdaA3M7NmzA+snPrZVAhKYOYH58+fPvBBLaCwBBUxju7a7DXviiSfihRdeyNbAXL16dcI1MCtXroy1a9fG4sWLu+uUpUtAAo0isHr16jhw4ED4r\/EEptVABcy0sJmJhbtnz57NQJw4cSLmzp0bjz76aHbc+nPmzJl47bXXXCPTCsZjCUhgQgInT56MQ4cOTZjGyP4loIDp376fVstZqHvjxo278t66dSvee++9u8IJGB4eDuzmzZscahKQgAQKEbh27VpcuHChUNoZJTJzLQkoYGrZbeU6fe7cuViyZMnou1\/WrFkTH3zwQaQRmXK9s3YJSEACEugHAgqYfujlDreRx6dfffXV2LdvX\/Yiuzlz5sTg4GCHa7E4CfQNARsqAQlMg4ACZhrQzBLZO2B4iR3mO2A8IyQgAQlIoNcEFDC9Jm59EqgaAf2RgAQkUEMCCpgadpouS0ACEpCABPqdgAKm38+A8tuvBxKQgAQkIIEpE1DATBmZGSQgAQlIQAISKJuAAqbsHrB+CUhAAhKQgASmTEABM2VkZpCABCQgAQlIoGwCCpiye8D6JSABCUhAAhKYMgEFzJSRmUECEpCABMonoAf9TkAB05AzYNmyZXHq1KnszbinT58uvCVPQxDYDAlIQAIS6CMCCpiGdfbQ0FDwdtwiRtqGNd\/mSKBnBKxIAhIol4ACplz+1i4BCUhAAhKQwDQIKGCmAa2KWfgS9KpVq7JvFOFfmlLaunVr9tVopoqYWmJLHGn4KCN52NfqRkB\/JSABCfQ3AQVMQ\/v\/+eefj6tXr2aCZt26dVkrt23bFufPnw\/isgB\/JCABCUhAAjUloICpacdN5DYjLAsWLIhz587FokWL4qGHHsrEDKM0V65cCeJIM1EZk8UZLwEJSEACEiiTgAKmTPo9qHvevHkxd+7cuH79eg9qswoJSEACEpBAbwjUVMD0Bk5daxkeHo6RkZFYuHBhPPbYYzFr1qx45513suYsXbp0dDQmC\/BHAhKQgAQkUEMCCpgadtpkLl+6dCmOHDkSjz\/+eGzcuDEuX74cR48ejcOHD8ecOXNicHBwsiKMl4AEJCCBJhJoUJsUMA3qzHxTECwrVqzI3gmzadOmLIrt+vXrA4GTBfgjAQlIQAISqCkBBUxNO24it1m4e+zYseAR6onSGScBCUigxwSsTgIdI6CA6RjK6hSUFu5WxyM9kYAEJCABCXSWgAKmszwrURqPS\/O+l6eeeip7jLoSTumEBKpAQB8kIIHGEFDANKYrf94Q3vGyZMmS7H0vfO+IN\/DmLf823p\/nck8CEpCABCRQHwIKmPr0VWFPGYHhEwHjfdCRONIULtCEnSJgORKQgAQk0CECCpgOgbQYCUhAAhKQgAR6R0AB0zvWPa9pz549kaaOeCJpz+1jnk7iKaWeO2OFEpCABCQggQ4SUMB0EGaViuKldXwDiZfW3bhxI3Pt4MGD2ZawbMcfCUhAAhKQQE0J9FLA1BRR\/dxmEe+CBQvi9ddfjx\/+8IejDeAFdoQRR5rRCHckIAEJSEACNSOggKlZh+muBCQgAQn0GwHb246AAqYdlZqH8YRReg\/Mr\/7qr462hlGXtWvXBnGkGY1wRwISkIAEJFAzAgqYmnVYUXd37dqVTSENDg5mH3Dko4779u3LxAtxRcsxnQQkIAEJSKCKBBQwVeyVDvm0f\/\/+7GOO+ffBKF46BNdiJCABCUigVAIKmFLxd6dypop42y6PTrfWQBhxpGmN81gC1SSgVxKQgATuJqCAuZuJIRKQgAQkIAEJVJyAAqbiHTQV99KL61jrMmfOnGDdS3qRXdoSdvXq1XARb3GyppSABCQggeoRUMBUr0+m7RHrW1jvsm3btuDldXzIkeNW27Rp07TrMKMEJCABCUigCgQUMFXohQl9mHokoyurVq0KFvFOPffUcmzYsCFYU8N2ajlNLQEJSEACEpg+AQXM9NlVPmeaUmL6iMW7HHfyW0h8U+mZZ56JWbNmVZ6FDkpAAhKQQLMITCpgmtXc\/mlNL76F9PnPfz7mzp0bt27d6h+wtlQCEpCABCpBQAFTiW7orBM8Is33jvjuUbe+hUQdTz31VLz66quddd7SJCABCTSDgK3oMgEFTJcBN7X4devWxcWLF+P999+ftImzZ88ObNKEJpCABCSQIzB\/\/vzckbsSGEtAATOWRyOOWMTL944YIenGt5BYsHv\/\/ffHwYMHC\/FauXJl8A2mxYsXF0pvIglIoAMEGlDE6tWr48CBA+E\/CbQjoIBpR6UBYTxSzRRSN76FtGbNmvjOd74Tly5dKkTqzJkz8dprrxVOX6hQE0lAAo0ncPLkyTh06FDj22kDp0dAATM9brXIxWPUre+AQdjMxHnWvrC+hhfi8XTT9u3bs49FsuVJp3ZlDw8PB3bz5s120YY1k4CtksCMCVy7di0uXLgw43IsoJkEFDDN7NeutYrpKd4xk4TR3r17s5fmsUUwda1iC5aABCQgAQnkCChgcjCatMs6lTfeeCMYJWk1XjzHSEqT2ntXWwyQgAQkIIFGE1DANLB70wvmLl++HGmkJL9lBIWRlE40\/ejRo0F5bDtRnmVIQAISkIAEihBQwBShNPU0peaYN29e9oK5c+fOleqHlUtAAhKQgAS6RUAB0y2yJZbLgtmRkZESPbBqCUhAAhKQwHQIFM+jgCnOqjYpebyZR6h594prXWrTbToqAQlIQAJTIKCAmQKsOiXlDbl8ZHHfvn13LeR1EW+delJfJSCBXhKwrvoQUMDUp68Ke5oW8fICufzi3bTPottOLeIt7JQJJSABCUhAAh0koIDpIMyqFJUW8V65cqUqLumHBCRQiICJJCCBogQUMEVJ1Sidi3hr1Fm6KgEJSEAC0yKggJkWtmpnYhHvkSNH4nOf+1y4iLfafVU17\/RHAhKQQF0IKGDq0lNT8BPRsnnz5rj33nvDRbxTAGdSCUhAAhKoDQEFTG26qrijLNBloW5atNu6JY40xUvsVUrrkYAEJCABCRQjoIApxqnyqRh14fHorVu3FvaVtOQpnMGEEpCABCQggYoQUMDkOsJdCUhAAhKQgATqQUABU49+Kuzlxo0b73px3enTp9uGkbZwwSaUgAQkIAEJtCdQSqgCphTsna+UNS2sbWld7zLZMXk6740lSkACEpCABLpLQAHTXb6WLgEJSEAC3SZg+X1JQAHTl91uoyUgAQlIQAL1JqCAqXf\/6b0EJFA+AT2QgARKIKCAKQG6VUpAAhKQgAQkMDMCCpiZ8TO3BMonoAcSkIAE+pCAAqYhnc6L7A4fPhyLFi1qSItshgQkIAEJSGB8AgqY8dnULmbBggUxNDQUvGG3h85blQQkIAEJSKDnBBQwPUfenQrTe2DefPPN4AV1fCKAUZnu1GapEpCABCQggXIJ1F\/AlMuvcrXv2rUrEzAjIyOxb9++2LNnT+V81CEJSEACEpDATAkoYGZKsIL5L126FOvXr8+mk5588sm7PiPg6Ez4TwISkEDfE6g7AAVM3Xuwjf9MHSFSmEpiSqn1cwJ8PoAppzZZDZKABCQgAQnUgoACphbdVNxJnkRi6ogc27ZtC6aU2NckIAEJVIuA3khgZgQUMDPjV5ncadTl4YcfzqaOHGWpTNfoiAQkIAEJdIGAAqYLUMsq8urVq9kC3v3795flgvVKoDYEdFQCEqg3AQVMvftv1HvWtGzatClYwDsa6GhOoU4AABAASURBVI4EJCABCUigoQQUMA3tWJtVdQL6JwEJSEACMyGggJkJPfNKQAISkIAEJFAKAQVMKdjLr1QPJCABCUhAAnUmoICpc+\/peyECS5YsCaxQ4ikmYuE0RvnYFLObXAISkIAEpkmgJAEzTW\/NJgEJSEACEpCABG4TUMDchuB\/zSYwb968wO65555I1qkWf\/e73w2M9+5gnSrXciQgAQm0JWDgKAEFzCgKd4oSSC\/NO336dPadpWPHjsWiRYuKZjedBCQgAQlIYMYEFDAzRthfBSBUdu7cGefPnw++scT3liAwODjIppLG2hTs7\/7u7yJZpxz9\/ve\/H9isWbMC61S5liOBihLQLQlUhoACpjJdUQ9HeFHe+vXrR7+xxPHFixdjzpw5jsLUowv1UgISkEAjCChgGtGN1W7E7NmzA6u2l3pXCwI62VcE5s+f31fttbFTI6CAmRovU7cQYD0M0zOMwjAa0xKdHa5cuTLWrl0bixcvzo57\/fOJT3wisH\/6p3+KZEyBYdP15dvf\/nZgP\/jBDwIbGBiIgYGB6RZnPglIoA2B1atXx4EDB8J\/EmhHQAHTjophhQik9TAjIyNx8ODBcfOcOXMmXnvttSZ8p2ncNhohAQl0nsDJkyfj0KFDnS\/YEhtBQAHTiG7sfSMQLy+99FJW8Y4dOyYUJ8PDw4HdvHkzS9\/rn4GBgWx05OOPP45k3\/rWtwKbri9vvfVWYB999FFgAwM\/q2O65ZlPAhK4m8C1a9fiwoULd0cYIoHbBBQwtyHU5r+KOJrEy40bN4IFveNNHVXEXd2QgAQkIIEGElDANLBTu92k9Mh02na7vm6Uf+vWrcBYv4MVqYNPBiT78Y9\/HFiRfKaRgAQkIIHOE5iKgOl87ZZYOwIs2l2wYEFgQ0ND2YvseKHdqVOngrjaNUiHJSABCUiglgQUMLXstvKcPnv2bPDKfF5ilzfCiCvPs+nV\/Hu\/93uBMQqDTVTKF77whUiW0g0MuPYlsXArAQmMR8DwbhBQwHSDqmVKQAISkIAEJNBVAgqYruK1cAlIQALlE9ADCTSRgAKmib1qmwoTeOCBBwL7gz\/4g8D+9E\/\/NMazJ554IpKlCnhBHpaO3UpAAhKQQG8IKGB6w9laJNDHBGy6BCQggc4TUMB0nqklVpTAPffcE8mSi\/\/zP\/8T2Cc\/+cnA\/v3f\/z2Sffe73w2M7zhhPHadLOX\/6U9\/Glg6disBCUhAAr0hoIDpDWdrKZGAVUtAAhKQQPMIKGCa16e2aBwCv\/RLvxTJWpP86Ec\/Cuz++++PZL\/1W78V2P\/+7\/8G1pqHY0ZfMPY1CUhAAhLoHQEFTNdZW4EEJCABCUhAAp0moIDpNFHLk4AEJCABCUhg5gQmKUEBMwkgo5tD4ObNm5GsU62aNWtWYJ0qz3IkIAEJSKAYAQVMMU6mkoAEJCCB\/iJgaytOQAFT8Q7Svc4R+NSnPhXJOlVq67eROlWu5UhAAhKQwMQEFDAT8zFWAhKQQDkErFUCEpiQgAJmQjxGNonAl7\/85UjWqXZ9+9vfDqxT5VmOBCQgAQkUI6CAKcbJVBLoNwK2VwISkEClCShgKt09OtdJAps3b45knSp3aGgosE6VZzkSkIAEJFCMgAKmGCdT9ZqA9UlAAhKQgAQmIKCAmQCOURKQgAQkIAEJVJOAAqZ9vxjaQAK\/8iu\/Esk61bzf\/d3fDaxT5VmOBCQgAQkUI6CAKcbJVBKQgAQkIAEJTEqgdwkUML1jbU0lE\/jpT38ayTrlysDAQAwMDHSqOMuRgAQkIIGCBBQwBUGZTAISkIAEqk9AD\/uHgAKmf\/q671s6MDCQjZYMDAx0jMU999wTWMcKtCAJSEACEihEQAFTCJOJJCABCRQhYBoJSKBXBBQwvSJtPaUT+Ju\/+ZtI1ilnfvKTnwTWqfIsRwISkIAEihFQwBTjZCoJ1IKATkpAAhLoFwIKmH7padspAQlIQAISaBABBUyDOrP8plTbgz\/6oz+KZJ3y9Bd+4RcC61R5liMBCUhAAsUI3FMsmakkIAEJSEACEpBAdQg0SsBUB6ueVJHAL\/\/yL0eyVv9+4zd+I7D0oju2LM7FCMda83gsAQlIQALlEVDAlMfemiUgAQlIQAJVIFBLHxQwtew2nZ4OgVu3bkWylH\/27NmBXbx4MbAUzpYX1GH\/\/M\/\/HBijMMmIx2bNmhUY+5oEJCABCfSOgAKmd6ytSQISkIAE2hEwTALTIKCAmQY0s0hAAhKQgAQkUC4BBUy5\/Gtb+549e+L06dOZsV\/Xhqxbty6wjz\/+OLCBgYHR7yVxjDGNhB0\/fjySpfZ+9NFHgaVjt7UkoNMSkEANCShgathpZbu8YcOGWLJkSezduzcz9gkr2y\/rl4AEJCCB\/iGggOmfvu5YSx955JEYGRmJt99+O44ePRpXr14NwjpWQZcKev\/99yPZk08+GdiaNWsCa1flwMDPRmN4pBpLC3jZ\/tqv\/VpgPGaNtctfOMyEEpCABCQwZQIKmCkjM8N9990XN27ciEuXLo3CIGz0wB0JSEACEpBAlwkoYLoMuAbFT8vF69evj+bL748G5nZ4TBnLBZWy+6lPfSqS7dixI7Df\/M3fDGxg4GejLe0cY\/0L9olPfCKSbdmyJbB333033r1t7fIZJgEJzIzA\/PnzZ1aAuRtNQAHT6O6tRuNWrlwZa9eujcWLF1fDIb2QgARqQWD16tVx4MCB8J8E2hEoX8C088qwyhPITxnl99s5fubMmXjttdfGTDm1S9etsK985SuB\/fmf\/3kk++xnPxt5S3X\/53\/+Z7TawMDPRmd4YV2ylP4b3\/hGYJSPpXC3EpDAzAmcPHkyDh06NPOCLKGRBBQwjezW7jaq3ZRRu7DkxfDwcGA3b95MQW4lIAEJTErg2rVrceHChUnT9WuCfm+3Aqbfz4BptP+dd96JBQsWBI9OY+wTNo2izCIBCUhAAhKYFgEFzLSw9XcmHp0+f\/58bN++PTP2CasTle9\/\/\/uB\/eM\/\/mNgTP9gf\/VXfxWt9md\/9meB\/cu\/\/Eskq1Nb9VUC3SFgqRIol4ACplz+ta19165dsXz58szYr21DdFwCEpCABGpJQAFTy27T6ZkSYNQI+9a3vhVYkfKOHDkSyYqkN013CVi6BCTQ3wQUMP3d\/7ZeAhKQgAQkUEsCCphadptOl09ADyQgAQlIoEwCCpgy6Vu3BCQgAQlIQALTIqCAmRa28jPpgQQkIAEJSKCfCShg+rn3bbsEJCABCUigpgSmKWBq2lrdloAEJCABCUigEQQUMI3oRhshAQlIQAK1IKCTHSOggOkYSguSgAQkIAEJSKBXBBQwvSJtPRKQgATKJ6AHEmgMAQVMY7rShkhAAhKQgAT6h4ACpn\/62pZKoHwCeiABCUigQwQUMB0CaTESkIAEJCABCfSOgAKmd6ytqXwCeiABCUhAAg0hoIBpSEfaDAlIQAISkEA\/EVDA9LK3rUsCEpCABCQggY4QUMB0BKOFSEACEpCABCTQLQLtylXAtKNimAQkIAEJSEAClSaggKl09+icBCQgAQmUT0APqkhAAVPFXtEnCUhAAhKQgAQmJKCAmRCPkRKQgATKJ6AHEpDA3QQUMHczMUQCEpCABCQggYoTUMBUvIN0TwLlE9ADCUhAAtUjoICpXp\/okQQkIAEJSEACkxBQwEwCyOjyCeiBBCQgAQlIoJWAAqaViMcSkIAEJCABCVSegAJm0i4ygQQkIAEJSEACVSOggKlaj+iPBCQgAQlIoAkEutwGBUyXAVu8BCQgAQlIQAKdJ6CA6TxTS5SABCQggfIJ6EHDCShgGt7BNk8CEpCABCTQRAIKmCb2qm2SgATKJ6AHEpBAVwkoYLqK18IlIAEJSEACEugGAQVMN6hapgTKJ6AHEpCABBpNQAHT6O61cRKQgAQkIIFmElDANLNfu9qqZcuWxalTp+L06dOZHTt2LBYtWjS2To8kIAEJSEACXSSggOki3CYWjVDZuXNnnD9\/PpYvXx4bN27Mmjk4OJht\/ZGABCQgAQn0gkBTBUwv2PVlHZcuXYr169fHrl27svZzfPHixZgzZ05jRmFmz54dixcvDrZZI2vyg79187uOPnM64PcTTzwR8+fP57A2hr\/PPfdc7fyuDWAd7SkBBUxPcfdnZVzs62a\/\/du\/nQkY\/Z7ddQ51Zf25z30uEwKIgjrZH\/\/xH9fK7\/68apbZ6vrUrYCpT19V0lPWwyxZsiQYhWE0Ju\/ktWvXsqmmlStXxtq1a2tj+Es72Op3d\/sNxnVmfeDAgTh+\/HhtDH\/hzbYufuMrU9ZcT\/Bdk0AioIBJJNxOmUBaDzMyMhIHDx68Kz8XnN27d8eWLVs0GXgOeA4UOgfaXS+4jtx1gTGg7wkoYPr+FJgYwIYNG+KNN97InjbiqaOtW7dmGRAvL730Ura\/Y8eOaB19ySJu\/yBi+OtJO5+NRslBDp4DUz8HuI7cvpz4nwTGEFDAjMHhQSuBo0ePxooVK7InjnjqaP\/+\/dliXcTLjRs3sgW944mX1rI8lkD1CeihBCRQFwIKmLr0VIX8TI9Mp22FXNMVCUhAAhLoEwIKmD7p6E41k0W7CxYsCGxoaGh0aokX2xHXqXr6tRzbLQEJSEACxQgoYIpxMtUdAmfPno1Vq1aNTikxrYQRRtydZG4kIAEJSEACXSWggOkq3roVrr8SkIAEJCCBehBQwNSjn2rrJdNKTC\/xBBNWh+8mHT58eHRqLD11VeUOaH1SDP+r7G873+DMecL50i6+amF79uwZPUfqcE7Dj\/OC\/wcx9gmrsuEjnPM+cn5wntAGthzn493vLwKVEjD9hb75reVR67p9N4kbKet7tm3bFqzx4UV2Vb5I4tvmzZvjlVdeyab18Bv\/Wy\/8VT7baAOcq+xj3jfOkccffzz27t2bMedpvKovaOd84HMffLusDucI4uXhhx\/OY8\/2n3\/++bh69WrGnS3HWYQ\/fUlAAdOX3d6bRvN4dd2+m7R06dLsAsl6nm9+85vBS\/oee+yx3gCbRi34yfojHm8nO8dc2O+77z4Oa2Hr1q2Ljz76qBa+4iTnyJkzZ4JXDHC8adOmwNivqnE+ILT4f7LK5whilpGVT3\/60\/GDH\/xgDE7iEOfnzp3Lwk+cOBGkIzwL6O+fvmy9AqYvu91GtyPAiBF\/pV6\/fn1M9MKFC8cce9A5Akx\/3X\/\/\/fHmm292rtAulsTNkpvolStXulhL54vmnObc5hxPbUhCoPO1zazEl19+Of7kT\/4kPvzwwzEFPfDAA9nx+++\/n235mTVrVqRwjrX+IqCA6a\/+LrW1XDjH+25SqY61VJ5uTvy1yl+tLdGVPkQQPPjgg1HVm1MrvDVr1sR3vvOduHnzZmtUZY9v3bqV\/eX\/xp03VNdhDQxfj3\/99dezadEXX3wxEAlp1K4joDtUCKNDaWSrXZGwf++997IothxnB\/70JQEFTF92e+8bzV9+rIdhSqbdd5N671G2IdKCAAAHUElEQVTzakQgsh7m8uXLUcWbUytx1pIQVgdf8TMZf\/UvXrw4nn322WBNCeGDg4NsKmusKXnqqacyf\/H7mWeeCdbFVNZhHZNAAQIKmAKQTFKMABdEng7AmMfmhkpOxAufHmB\/ou8mEV8FS1NG+M2wexV8mswHWPPBO9a\/VH09Bm2B7RNPPBGsY+B4htbz7IxmMEKHsc+0En3Qc0cKVIhf+Ief+Iuxz2gocQWKqEwSxGOaMmLLcWWc05GeE1DA9Bx5cytkmJqX2mEsLGU4mBsV4oWpGBb0cvGsKgF8w89W\/9KUUmt4VY65CSFe+EhgHcQL3B599NHsbc7bt2\/PHkdmJAOxyPQG02CkqaINDw9nC7tbfWNkkbjWcI87R6DdlBFTSIR3rhZLqhMBBUydequGvqah9bStehNYO5L+Mv385z8fc+fOjbfeemtit0uMRSAyNcfICwKyRFemVDXrHFasWJE9Dovg5ZF1xCNtIW5KhfUwMSL34sWL8dTt6RjYY+wTRlwPXSlcFX9IcH7gJ\/5i7BNGXOGCSk6Irx988EGwbgpX2HJMOMda\/xFQwPRfn\/esxYwMMHSNcYNiagnLTy\/1zJmCFbEegwv7vn37svUCr776alT5AslIBo+S8s4M2Carw8LSgl1SuWQIRQQL5zSG8CKsco7mHEp\/QOAvhs91Ga3LNSO++tWvZiN3nOdcVzjOx7vfXwQUMPXv78q2gBs\/U0n8hZ03woirquNc2JO\/CJqq+olfjFbkRzKS31WfrsP3vMG56udF3l8ES2LN+ZKPq+I+o0OcE3XxOfkL5zxPrhucJ7SDLcf5ePf7i4ACpr\/629ZKQAISkIAEGkFg5gKmERhshAQkIAEJSEACdSKggKlTb+mrBCQgAQk0hoANmRkBBczM+JlbAhKQgAQkIIESCChgSoBulRKQgATKJ6AHEqg3AQVMvftP7yUgAQlIQAJ9SUAB05fdbqMl8DMCvNSMd8bwYcLWN+CmOOLZ\/1mOn\/\/mPx2Rvmv089jJ94qkoN7nnnuuSNIpp6G9tJt3ivCtoCkXYAYJSKBUAgqYUvFbuQTKJcD7Nvg+FW805QN\/CIbkES8\/403EvN6fdCk8v+Wlf3wGgPe45MM7sY8vfIaCl\/R1orzWMtI7dL73ve+1RnksAQnUgIACpgadpIvdIGCZiQDi5MiRI8Ebfb\/4xS9mwYyoIByq\/ibizFl\/JCCBviSggOnLbrfREhhLgNGIM2fOxOOPPx6Il7Vr18abb74ZUxlZYUqJ6aa\/\/du\/zT7QmKZm+KQEn4\/gGKP8VDujLOQhHCMd6Qln9IXXxT\/55JNBGsLIx3QPaTGmgJgKIpx8J06ciL\/8y7\/M6k9lUR9pk5Gf9JoEJFBvAgqYkvrPaiVQNQIHDx4MppKYEhoZGQmOp+ojguPf\/u3fso807t27Nx588MHYvXt3vPDCC1kYoghxhNjAvva1rwXfFeLV8Nj58+ez9PPmzQumtpiiIg+vwccXhAxb0mKvvPJKbNmyJZKImTVrVvz6r\/969h0rXjX\/wAMPBPXhC+m3bduWfUsHUUM5mgQkUF8CCpj69p2eS6CjBJhKQkxQKFuO2Z+K8ZHA48ePZ1nefvvtTBAhStI3a65cuZLF8fPYY49Fq1BCNBG2bt06kowxPlz5yU9+MvugX4pghOjy5cujXygmPO\/7Zz7zmUDUEI7hB8KGfBxrEpBA7QiMOqyAGUXhjgT6mwCjGEwh\/dd\/\/Vc2lcTxVIkgPoaHhwtlW7hwYTYaMjQ0lE35MMXDPqM47QpAjNx7772xb9++0fTkYa1OPn1eJH3zm9\/MRNT27duzPE4f5Um5L4F6E1DA1Lv\/9F4CHSHAdM7mzZvj8u3RDKZkmEpqfSqpIxXlCrnvvvuCKSKmrJjeyVvrV4jJhuBhhGfbtm3ZdFQ+\/XhfhGYUiekn0iKOEDuIHoUMRLVpETBTZQgoYCrTFToigfIIPP\/881nlX\/3qV4ObfnoqiUeps4gu\/Fy\/fj14TJv1LkWKZ2SF6SDWtRRJ35qGaaMkZBjlQbS1pvFYAhKoDwEFTH36Sk8l0BUCLGhlZCL\/yHR6Kolw4rtRcVork8QTdTBtxZNF1ImQYsSFkRri0nRQfmQIEcLTRjwBRZpWoxzKo9wUt3Tp0mzkh\/UwKaxGW12VgATuEFDA3AHhRgL9SIAbPFM4POnDCEWeAdM4vOTt6aefHn3KJx8\/030EBE8nMRrCtA7GWhWeLEq+nDt3LhBRiBRGangyiXqZDiI962FYJIyvhLca5fB4OOWSHpszZ050c2Sp1QePJSCB7hBQwHSHq6VKoBYEuMEzrTKeAGBtyYoVK4IRmaxBE\/xQButNGDkhGVuOCecYoz6eAkK8cMyWY3xIRhriMPYJJw1pU5mEJUvlE0868pA3GfEpLVt8opwU71YCEqgnAQVMPftNryUgAQlIQAJ9TUAB09fdX7vG63DFCDD9w3QOU1EVc21Sd1gXw\/oYpqgmTWwCCUigcgT+HwAA\/\/\/4i2dBAAAABklEQVQDAIXFlYuN3V07AAAAAElFTkSuQmCC","height":337,"width":560}}
%---
%[output:6c923ce3]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4680\n    0.5000\n    0.5100\n    0.5220\n\nFree cells: 219 | Unknown cells: 16387 | Raw frontier pixels (pre-filter): 17\n","truncated":false}}
%---
%[output:5664d713]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 3\n","truncated":false}}
%---
%[output:5525e5bf]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n         0    2.3500\n\nCandidate Frontiers:\n   -0.6500    2.9000\n   -0.7500    2.2000\n    0.4500    2.2000\n\nDistances:\n    0.8515\n    0.7649\n    0.4743\n\n","truncated":false}}
%---
%[output:188b138e]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4860\n    0.5000\n    0.5770\n    0.5950\n\nFree cells: 374 | Unknown cells: 17633 | Raw frontier pixels (pre-filter): 80\n","truncated":false}}
%---
%[output:4eab4f20]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 3\n","truncated":false}}
%---
%[output:542ddc08]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n   -0.6374    2.2225\n\nCandidate Frontiers:\n   -0.6874    2.6000\n   -2.4874    1.6000\n   -2.9874    0.9000\n\nDistances:\n    0.3808\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:8ce1f408]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4770\n    0.5000\n    0.5220\n    0.5860\n    0.5950\n\nFree cells: 371 | Unknown cells: 17629 | Raw frontier pixels (pre-filter): 86\n","truncated":false}}
%---
%[output:9e0c5df0]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 4\n","truncated":false}}
%---
%[output:74810e84]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n   -0.6702    2.4704\n\nCandidate Frontiers:\n   -1.4202    2.3000\n   -2.6202    1.5000\n   -0.4202    1.9000\n   -3.0202    0.9000\n\nDistances:\n       Inf\n       Inf\n    0.6227\n       Inf\n\n","truncated":false}}
%---
%[output:8b24968f]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4200\n    0.4440\n    0.4770\n    0.5000\n    0.5750\n    0.5860\n\nFree cells: 394 | Unknown cells: 17625 | Raw frontier pixels (pre-filter): 78\n","truncated":false}}
%---
%[output:7830d4de]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 3\n","truncated":false}}
%---
%[output:72411daf]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n   -0.4695    2.0124\n\nCandidate Frontiers:\n   -1.4202    2.3000\n   -2.6202    1.5000\n   -3.0202    0.9000\n\nDistances:\n   Inf\n   Inf\n   Inf\n\n","truncated":false}}
%---
%[output:8b692f51]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4310\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5080\n    0.5360\n\nFree cells: 517 | Unknown cells: 18832 | Raw frontier pixels (pre-filter): 108\n","truncated":false}}
%---
%[output:16dae237]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 8\n","truncated":false}}
%---
%[output:5c304ea3]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n   -1.2831    2.2585\n\nCandidate Frontiers:\n   -1.2331    2.7000\n   -2.0331    2.2000\n    0.0669    2.1000\n   -0.7331    1.9000\n   -2.0331    1.7000\n   -0.7331    1.7000\n   -3.2331    0.9000\n   -3.6331    0.3000\n\nDistances:\n       Inf\n       Inf\n    1.3593\n    0.6565\n       Inf\n    0.7839\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:42f45f85]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4530\n    0.4690\n    0.4770\n    0.4800\n    0.5000\n    0.5080\n    0.5360\n\nFree cells: 497 | Unknown cells: 18823 | Raw frontier pixels (pre-filter): 106\n","truncated":false}}
%---
%[output:7d366c6f]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 8\n","truncated":false}}
%---
%[output:054068b9]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n   -0.8223    1.9582\n\nCandidate Frontiers:\n   -1.2331    2.7000\n   -2.0331    2.2000\n    0.1669    2.1000\n   -0.7331    1.9000\n   -2.0331    1.7000\n   -0.7331    1.7000\n   -3.2331    0.9000\n   -3.6331    0.3000\n\nDistances:\n       Inf\n       Inf\n    0.9994\n    0.1065\n       Inf\n    0.2732\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:1a60ed58]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5360\n    0.5860\n\nFree cells: 497 | Unknown cells: 18822 | Raw frontier pixels (pre-filter): 100\n","truncated":false}}
%---
%[output:94685438]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 6\n","truncated":false}}
%---
%[output:310f4956]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    0.0191    2.0788\n\nCandidate Frontiers:\n   -1.2331    2.7000\n   -2.0331    2.2000\n    0.1669    2.1000\n   -2.0331    1.7000\n   -3.2331    0.9000\n   -3.6331    0.3000\n\nDistances:\n       Inf\n       Inf\n    0.1494\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:1067cbee]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5270\n    0.5950\n\nFree cells: 512 | Unknown cells: 20192 | Raw frontier pixels (pre-filter): 91\n","truncated":false}}
%---
%[output:66ad90b1]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:3101f495]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n   -1.1007    2.6343\n\nCandidate Frontiers:\n   -1.1331    3.1000\n    1.1669    3.1000\n   -1.0331    2.7000\n   -2.2331    1.9000\n   -2.6331    1.3000\n\nDistances:\n       Inf\n    2.3149\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:7613bc76]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4210\n    0.4530\n    0.4620\n    0.4680\n    0.4770\n    0.4800\n    0.4980\n    0.5000\n    0.5360\n    0.5540\n    0.5630\n    0.5720\n    0.5890\n    0.5950\n\nFree cells: 1046 | Unknown cells: 21016 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:86a9389b]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 7\n","truncated":false}}
%---
%[output:54469f02]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0543    3.0769\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -0.3331    1.0000\n   -1.5331   -0.6000\n   -3.4331   -0.1000\n   -1.9331   -0.7000\n\nDistances:\n    0.1149\n       Inf\n       Inf\n    2.4977\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:29b56d65]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4010\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.4860\n    0.5000\n    0.5030\n    0.5210\n    0.5720\n    0.5950\n\nFree cells: 1157 | Unknown cells: 20856 | Raw frontier pixels (pre-filter): 161\n","truncated":false}}
%---
%[output:40543d9e]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 8\n","truncated":false}}
%---
%[output:9d45ad5f]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n   -0.2511    1.1228\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -0.2331    2.4000\n    0.2669    2.1000\n   -2.3331    1.3000\n   -0.0331    1.6000\n   -1.3331   -1.1000\n   -1.9331   -0.7000\n\nDistances:\n    2.4331\n       Inf\n    1.2773\n    1.1060\n       Inf\n    0.5246\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:78c324ab]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4010\n    0.4030\n    0.4210\n    0.4300\n    0.4530\n    0.4770\n    0.4800\n    0.4860\n    0.5000\n    0.5210\n    0.5310\n    0.5720\n    0.5950\n\nFree cells: 1162 | Unknown cells: 20855 | Raw frontier pixels (pre-filter): 157\n","truncated":false}}
%---
%[output:712de69b]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 7\n","truncated":false}}
%---
%[output:88dd3c98]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n   -0.0849    1.4866\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -0.2331    2.4000\n   -2.3331    1.3000\n   -0.0331    1.6000\n   -1.3331   -1.1000\n   -1.9331   -0.7000\n\nDistances:\n    2.0420\n       Inf\n    0.9253\n       Inf\n    0.1246\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:7c0cdd24]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4010\n    0.4030\n    0.4210\n    0.4470\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5210\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1141 | Unknown cells: 20854 | Raw frontier pixels (pre-filter): 154\n","truncated":false}}
%---
%[output:608ffbe2]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 6\n","truncated":false}}
%---
%[output:1a30ea59]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n   -0.2130    2.2763\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -0.0331    1.6000\n   -1.3331   -1.1000\n   -1.9331   -0.7000\n\nDistances:\n    1.6071\n       Inf\n       Inf\n    0.6998\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:76e29847]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4010\n    0.4030\n    0.4210\n    0.4470\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5210\n    0.5720\n    0.5950\n\nFree cells: 1142 | Unknown cells: 20854 | Raw frontier pixels (pre-filter): 154\n","truncated":false}}
%---
%[output:423da240]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 6\n","truncated":false}}
%---
%[output:41f48588]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n   -0.0716    1.7448\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -0.0331    1.6000\n   -1.3331   -1.1000\n   -1.9331   -0.7000\n\nDistances:\n    1.8359\n       Inf\n       Inf\n    0.1498\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:5fc619f4]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1154 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 143\n","truncated":false}}
%---
%[output:44e6b0df]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:1fce6472]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:67ae74ab]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4330\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5030\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20850 | Raw frontier pixels (pre-filter): 149\n","truncated":false}}
%---
%[output:99236957]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 6\n","truncated":false}}
%---
%[output:1d554454]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n   -1.9331   -1.6000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:56614074]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5440\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:7c230872]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:822f1794]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:8846cbaf]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:93df0719]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:907ef0b9]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:3c64f69c]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:8ede2b63]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:5df347d1]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:4ff3dc47]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:12184532]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:5ef75461]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:216d1806]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:90bd947a]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:156f771f]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:00e596b8]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:1e3056db]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:8463c10d]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:39b6359c]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:7478cae9]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:55c0fa50]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:462f8185]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1160 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:2116cf77]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:80d3275b]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:22fe35e0]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:2e014478]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:2cd8131d]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:368448ba]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:171ecbc4]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:6e5293c6]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:4d8cfe57]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:9ed489c8]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:445efd5c]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:92738da0]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:30b167bb]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:3e7cfeb5]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:337bd168]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:25682c6c]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:9a51a3f1]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:01d082aa]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:25c33a33]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:454ae1f3]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:60ba9693]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:225f488c]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:2d82e163]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
%[output:25eefa3d]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4030\n    0.4210\n    0.4530\n    0.4770\n    0.4800\n    0.5000\n    0.5720\n    0.5860\n    0.5950\n\nFree cells: 1159 | Unknown cells: 20849 | Raw frontier pixels (pre-filter): 147\n","truncated":false}}
%---
%[output:0c153430]
%   data: {"dataType":"text","outputData":{"text":"Frontier candidates found: 5\n","truncated":false}}
%---
%[output:339c2e79]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    1.0752    2.9997\n\nCandidate Frontiers:\n    1.1669    3.1000\n   -2.5331    2.0000\n   -2.3331    1.3000\n   -1.3331   -1.1000\n   -1.8331   -0.7000\n\nDistances:\n    0.1359\n       Inf\n       Inf\n       Inf\n       Inf\n\n","truncated":false}}
%---
