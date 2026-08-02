clear
clc

%% -------------------------------------------------------
% UDP Receivers
%% -------------------------------------------------------

uRanges   = udpport("datagram","LocalPort",25000);
uAngles   = udpport("datagram","LocalPort",25001);

% Combined telemetry packet
uTelemetry = udpport("datagram","LocalPort",25002);

disp("Waiting for LiDAR data..."); %[output:7a5c5fdb]

%% -------------------------------------------------------
% Create SLAM object
%% -------------------------------------------------------

slamObj = lidarSLAM(10,20,1000);

% Reduce scan registration search space
slamObj.TranslationSearchRange = [3 3];
slamObj.RotationSearchRange    = deg2rad(45);

% Ignore scans when the robot barely moves
slamObj.MovementThreshold = [0.02 deg2rad(1)];

acceptedScans = 0;
receivedScans = 0;

ranges = [];
angles = [];
telemetry = [];
startTelemetry = [];

%% -------------------------------------------------------
% Ground Control Station Figure
%% -------------------------------------------------------

figure('Name','Ground Control Station'); %[output:2f8071be]

ax = axes; %[output:2f8071be]

grid(ax,"on"); %[output:2f8071be]
hold(ax,"on"); %[output:2f8071be]

%% -------------------------------------------------------
% Main Loop
%% -------------------------------------------------------

while true

    %% Receive latest ranges

    if uRanges.NumDatagramsAvailable > 0

        pkt = read(uRanges,1);

        ranges = typecast(uint8(pkt.Data),'single');

    end

    %% Receive latest angles

    if uAngles.NumDatagramsAvailable > 0

        pkt = read(uAngles,1);

        angles = typecast(uint8(pkt.Data),'single');

    end
%% Receive telemetry packet

%% Receive telemetry packet

if uTelemetry.NumDatagramsAvailable > 0

    pkt = read(uTelemetry,1);

    telemetry = typecast(uint8(pkt.Data),'single');

    if isempty(startTelemetry)
        startTelemetry = telemetry(1:2);
    end

end

    %% Process only when both packets have arrived

    if ~isempty(ranges) && ~isempty(angles)

        receivedScans = receivedScans + 1;

        % Process every 5th scan - if mod(receivedScans,5)==0
        if true

            scan = lidarScan(double(ranges),double(angles));

            isAccepted = addScan(slamObj,scan);

            if isAccepted

                acceptedScans = acceptedScans + 1;

                %% Update visualization every 10 accepted scans

                if mod(acceptedScans,50)==0

                    %----------------------------------------------------
                    % Extract scans and estimated poses
                    %----------------------------------------------------
                    [scans,poses] = scansAndPoses(slamObj);

                    fprintf("Total accepted poses = %d\n", size(poses,1));
                    %----------------------------------------
                    % Compare SLAM distance vs Telemetry distance
                    %----------------------------------------

                    if size(poses,1) >= 2
    slamDistance = sum(vecnorm(diff(poses(:,1:2)),2,2));
else
    slamDistance = 0;
end

                    if ~isempty(startTelemetry) && numel(telemetry)==6

                        teleDistance = hypot(...
                            telemetry(1)-startTelemetry(1),...
                            telemetry(2)-startTelemetry(2));

                        fprintf("\n==============================\n");
                        fprintf("SLAM travelled      : %.2f m\n", slamDistance);
                        fprintf("Telemetry travelled : %.2f m\n", teleDistance);
                        fprintf("==============================\n");

                    end

% Decide which pose we're using
if numel(telemetry) == 6
    currentPose = [telemetry(1), telemetry(2), telemetry(4)];
else
    currentPose = poses(end,:);
end

disp("Last SLAM pose:");
disp(poses(end,:));

disp("Current telemetry pose:");
disp(currentPose);

map = buildMap(...
    scans,...
    poses,...
    slamObj.MapResolution,...
    slamObj.MaxLidarRange);

                    %----------------------------------------------------
                    % Detect frontiers
                    %----------------------------------------------------

                    frontierMask = detectFrontiers(map);

frontierCentroids = clusterFrontiers(frontierMask);

disp("----------------------------------------");
disp("Telemetry Pose:");
fprintf("Telemetry Pose : X=%.2f  Y=%.2f  Theta=%.2f\n", ...
    currentPose(1), currentPose(2), currentPose(3));

disp("SLAM Pose:");
fprintf("SLAM Pose      : X=%.2f  Y=%.2f  Theta=%.2f\n", ...
    poses(end,1), poses(end,2), poses(end,3));

bestFrontier = selectFrontier(...
    map,...
    frontierCentroids,...
    currentPose);


                    %----------------------------------------------------
                    % Figure 2 : Frontier Mask
                    %----------------------------------------------------

                    figure(2)
                    clf

                    imagesc(frontierMask)

                    axis equal
                    axis tight

                    title(sprintf("Detected Frontiers (%d scans)",acceptedScans))

                    drawnow limitrate

                    %----------------------------------------------------
                    % Ground Control Station
                    %----------------------------------------------------

                    cla(ax);

                    show(map,'Parent',ax);

                    hold(ax,"on");

                    %----------------------------------------------------
                    % Convert frontier cells to world coordinates
                    %----------------------------------------------------

                    %----------------------------------------------------
% Plot Frontier Cluster Centroids
%----------------------------------------------------

if ~isempty(frontierCentroids)

    worldCentroids = grid2world(map,frontierCentroids);

    disp("World Frontier Centroids:");
fprintf("Number of Frontiers : %d\n", size(worldCentroids,1));

    disp("Chosen Frontier:");
    disp(bestFrontier);

    plot(ax,...
        worldCentroids(:,1),...
        worldCentroids(:,2),...
        'gs',...
        'MarkerFaceColor','g',...
        'MarkerSize',12);

end

%----------------------------------------------------
% Plot Selected Frontier
%----------------------------------------------------

if ~isempty(bestFrontier)

    plot(ax,...
        bestFrontier(1),...
        bestFrontier(2),...
        'b*',...
        'MarkerSize',18,...
        'LineWidth',2);

end
                    %----------------------------------------------------
                    % Latest estimated pose
                    %----------------------------------------------------

                    if numel(telemetry) == 6

    x = telemetry(1);
    y = telemetry(2);
    theta = telemetry(4);

else

    latestPose = poses(end,:);

    x = latestPose(1);
    y = latestPose(2);
    theta = latestPose(3);

end

                    % Draw drone

                    plot(ax,...
                        x,...
                        y,...
                        'ro',...
                        'MarkerFaceColor','r',...
                        'MarkerSize',10);

                    % Draw heading

                    arrowLength = 0.5;

                    quiver(ax,...
                        x,...
                        y,...
                        arrowLength*cos(theta),...
                        arrowLength*sin(theta),...
                        0,...
                        'r',...
                        'LineWidth',2,...
                        'MaxHeadSize',2);

                    title(ax,...
                        sprintf("Ground Control Station | Accepted Scans : %d",...
                        acceptedScans));

                    drawnow limitrate;
                    disp("----------------------------------------");
                    disp(" ");

                end

            end

        end

        ranges = [];
        angles = [];

    end

    pause(0.01);

end


%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":52.2}
%---
%[output:7a5c5fdb]
%   data: {"dataType":"text","outputData":{"text":"Waiting for LiDAR data...\n","truncated":false}}
%---
%[output:2f8071be]
%   data: {"dataType":"image","outputData":{"dataUri":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAiAAAAFICAYAAABpxkW2AAAQAElEQVR4AezdT4hV5\/0\/8IeAfygiNATrSGgrSNx0NU46NYs2G7uoodBMMOAmq5TSqRAhOCAuXAyFCQEFsQgurBuhQ52CNIvioraF2unEWSm4sI6BMDUhFEcUZDa\/Xz8n32uvd+7Mnfv\/\/HmFPPee85znnHvO63nu3Pe959zrSy+\/\/PL\/UxgYA8aAMWAMGAPGwCDHwEvJfwQIECBAgMCABTycAGIMECBAgAABAgMXEEAGTu4BCRAgQIAAAQHEGCBAgAABAgQGLiCADJzcAxIgQIAAAQICiDFAgAABAgQIDFxAABk4uQckQIAAAQIEBBBjgAABAgQIEBi4gAAycHIPSIAAAQIECAggxgABAgQIECAwcAEBZODkHpAAAQIECBAQQIwBAgQIECBAYOACAsjAyT0gAQIECBAgIIAYAwQIECBAgMDABQYeQAZ+hB6QAAECBAgQyJ2AAJK7LrFDBAgQIECg5wK526AAkrsusUMECBAgQKD8AgJI+fvYERIgQIAAgdwJCCC56xI7RIAAAQIEyi9Q2QBy+fLlNDMzU\/4edoQECBBIiQGB3AlUMoBE+Hjttddy1xl2iAABAgQIVEWgUgFkfHw8Xb9+Pb3yyivpP\/\/5T1X62HESIECAAIHcCVQqgIT+xYsX069+9av07NmzmFUIECBAgACBIQhUKoDMz8+n2dnZTTOPjIyk+rJt27akMCjgGDBuPXeNgYKPgU2\/cBWoYaUCSDv9EsHj1KlTaW5u7nk5efJkGhsbUzoweOONN9JPfvKTFPcMux9D4cize8faWOTZO8sw5dl7z7iEIN78tPM6lve2Asg6PRQBZHR0NE1PT6fJycmsXLp0Kd2+fVvpwOBf\/\/pXevr0abpz587g\/TrY37z3M8\/ePg958szzcz7G5ze+8Y11Xq2KWy2AtOi7xcXFVCsPHjxIKysrSocGEUD49W788OydZYxLnjxjHOS1rK6utni1Kt5iAaR4fdbuHmtPgAABAgRyJyCA5K5L7BABAgQIECi\/QPkDSJM+XFpaShMTE2lqaqrJUlUECBAgQIBAvwUqGUD6jWr7BAgQIECg6gKtjl8AaSVkOQECBAgQINBzAQGk56Q2SIAAAQIECLQSEEBaCVlOgAABAgQI9FxAAOk5qQ0SIECAAAECrQQEkFZClhMgQIAAAQI9FxBAek5qgwQIECBAgEArAQGklZDlBAgQIECAQM8FBJCek9ogAQIECBAg0EpAAGklZDkBAgQIECDQcwEBpOekNkiAAAECBAi0EhBAWglZToAAAQIECPRcQADpOakNEiBAgAABAq0EBJBWQpYTIECAAAECPRcQQHpOaoMECBAgQIBAKwEBpJWQ5QQIECBAgEDPBXoeQHq+hzZIgAABAgQIlE5AACldlzogAgQIEKigQOEOWQApXJfZYQIECBAgUHwBAaT4fegICBAgQIBA4QQEkMJ1mR0mQIAAAQLFFxBAit+HjoAAAQIECBROQAApXJfZYQIECBAgUHwBAaT4fegICBAgQIBA4QQEkMJ1mR0mQIAAAQLFFxBAit+HjoAAAQIECBROQAApXJfZYQIECBAgUHwBAaT4fegICBAgQIBA4QQEkMJ1mR0mQIAAAQLFFxBAit+HjoAAAQIECBROQAApXJfZYQIECBAgUHyB4geQ4veBIyBAgAABApUTEEAq1+UOmAABAgQIdC\/Q7RYEkG4FrU+AAAECBAi0LSCAtE1mBQIECBAgQKBbAQGkW0HrEyBAgAABAm0LCCBtk1mBAAECBAgQ6FZAAOlW0PoECBAgQIBA2wICSNtkViBAgAABAgS6FRBAuhW0PgECBAgQINC2gADSNpkVCBAgQIAAgW4FBJBuBa1PgAABAgQItC1QigAyMzOTbt68mZWY3kghltfaXr16Ne3du3ej5pYRaCKgigABAgS6FSh8ADly5EgaHR1NZ86cyUpMR10zmGPHjmVtP\/jgg3T06NGsyenTp7N7NwQIECBAgMDgBAofQA4cOJAeP36cFhYW0uzsbFpeXk5R14zw1Vdfzdp++eWXaWlpKd27dy\/t2LHDpyDNsDaos4gAAQIECHQrUPgAsnv37vTkyZMsUNQwoq42XX\/\/+eefp507d6Zdu3ZloWPfvn1ZCIkwUt\/ONAECBAgQINBfgcIHkOB5+PBh3GWlfjqrqLs5d+5cunjxYvroo4\/SlStX0o0bN9LU1FRdi7WTIyMjqVa2bduWtm1TOnHYsmVL2rp1a9q+fXvqZH3rvDjueL7o0e344Mmz2zHUz\/VjfK59dSp+zUvFP4TNH0FcgPr++++nEydOpIMHD6axsbF0+fLlDTdw\/vz5NDc3l5WTJ09m68R6ylhbFnFtzv79+7NrcNi1Z9fMi2f3hvWuPHnWj4e8Tcf4jE\/uN3yxKuDCtgNIHo+x\/pRL\/XT9vsa3XeKUy+LiYpqfn88WffLJJ2nPnj1pvYtWo9H09HSanJzMyqVLl9Lt27eVDgzu3r2b7t+\/n+7cucOvA7\/Gccezt89Dnjwbn2N5mo\/x+ejRo3hJKlUpfABpdsqlWV2nvRaBpVYePHiQVlZWlA4Nnj59yq5Du2bjjmdvn4s8eTZ7nuWlbnV1tdOXsdyuV\/gAcuvWreefYsQnGfGJRtQ1iseFpvGtl\/goa3x8PFt8+PDh7Fsx8Q2arMINAQIECBAgMBCBwgeQ+OptfEJx\/PjxFCWmoy704rRL\/NhY\/P5HzMcFp\/E13bNnz2Y\/WhZfwf3www9f+AZNtFMIECBAIGcCdqd0AoUPINEjESziotIoMR11UeJTj4mJiRTffon5KO+99152AWq0jWXRJuoVAgQIECBAYHACpQggg+PySAQIEBiKgAclUDoBAaR0XeqACBAgQIBA\/gUEkPz3kT0kQIAAAQKlExBAStelDogAAQIECORfQADJfx\/ZQwIECBAgUDoBAaR0XeqACBAgQIBA\/gUEkPz3kT0kQIAAAQKlExBAStelDogAAQIECORfQADJfx\/ZQwIECBAgUDoBAaR0XeqACBAgQIBA\/gXyH0Dyb2gPCRAgQIAAgTYFBJA2wTQnQIAAAQJVEOj3MQog\/Ra2fQIECBAgQGCNgACyhkQFAQIECBAg0G8BAaTfwrZPgAABAgQIrBEQQNaQqCBAgAABAgT6LSCA9FvY9gkQIECAAIE1AgLIGhIVBAgQIECAQL8FBJB+C9s+AQIECBAgsEZAAFlDooIAAQIECBDot4AA0m9h2ydAgAABAgTWCAgga0hUECBAgAABAv0WEED6LWz7BAgQIECAwBoBAWQNiQoCBAgQIECg3wICSL+FbZ8AAQIECBBYIyCArCFRQYAAAQIECPRbQADpt7DtEyBAgAABAmsE1gSQNS1UECBAgAABAgR6LCCA9BjU5ggQIECAQAcClVtFAKlclztgAgQIECAwfAEBZPh9YA8IECBAgEDlBASQynW5AyZAgAABAsMXEECG3wf2gAABAgQIVE5AAKlclztgAgQIECAwfAEBZPh9YA8IECBAgEDlBASQynW5AyZAgAABAsMXEECG3wf2gAABAgQIVE5AAKlclztgAgQIECAwfAEBZPh9YA8IECBAgEDlBASQynW5AyZAgAABAsMXEECG3wf2gAABAgQIVE5AAKlclztgAgQIECAwfIHhB5DhG9gDAgQIECBAYMACpQggMzMz6ebNm1mJ6Y0Mjx07lrWL9tevX0\/j4+MbNbeMAAECBAiUUmDYB1X4AHLkyJE0Ojqazpw5k5WYjrpmsFH\/zjvvpCtXrqSDBw+mxcXFdOLEibR3795mzdURIECAAAECfRIofAA5cOBAevz4cVpYWEizs7NpeXk5RV0zr6h\/8OBBOnfuXLZ4amoqTUxMpKWlpWzeDQECBAhURcBxDlug8AFk9+7d6cmTJy+EiKhrhI1POfbt25cePnzYuGjD+ZGRkVQr27ZtS0pnBlu2bElbt25N27dvZ9iDccSzs3G43vOXJ8\/1xkYe6mN8bvhCVdCFLxV0v1\/Y7fpQUT\/9QqP\/m3n27FmKaz82ew3I+fPn09zcXFZOnjyZxsbGlA4M4tTY\/v37s9NlDLsfQzy7N6wfh1X0rD\/+Xk\/z7P343LVr1\/+9ipXnrhQBpJ3ueOONN9KpU6eya0DidE2ra0Cmp6fT5ORkVi5dupRu376tdGBw9+7ddP\/+\/XTnzh1+Hfg1jjuevX0e8uTZ+BzL03yMz0ePHrXzUleItqUIIPWnXOqnm\/VAXHg6Pz+fLfrkk0\/Szp070+uvv57NN7uJ9rUS14+srKwkpTODp0+fsuvh+OHZ2Tj8+vm7dl2ea03Ws9pMPc\/eeq6urjZ7iSp0XeEDSLNTLs3q4kLTuFaksbeiUz\/77LPGavMECBAgQIBAHwUKH0Bu3bqV9uzZk+IrtlFiOuqamX366afZNQi13\/44fPhw+uqrr1LtE5Fm66gjUEYBx0SAAIFhCxQ+gMRXb+MUyfHjx1OUmI66gI1vvly9ejXFj4\/FfHz99tq1a+ns2bPZj5Ht2LEjnT59OhYpBAgQIECAwAAFCh9Awip+zyN+WCxKTEddlDjtEr\/zEcEj5qPEdLSLEsuiTdQrVRJwrAQIECAwbIFSBJBhI3p8AgQIECBAoD0BAaQ9r1K0dhAECBAgQGDYAgLIsHvA4xMgQIAAgQoKVDCAVLCXHTIBAgQIEMiZgACSsw6xOwQIECBAoJQCDQclgDSAmCVAgAABAgT6LyCA9N\/YIxAgQIAAAQINAgJIA4hZAgQIECBAoP8CAkj\/jT0CAQIECBAg0CAggDSAmCVAgAABAgT6LyCA9N\/YIxAgQIAAAQINAgJIA4hZAgQIECBAoP8CAkj\/jT0CAQIECBAg0CAggDSAmCVAgAABAgT6LyCA9N\/YIxAgQIAAAQINAgJIA4hZAgQIECBAoP8CAkj\/jT0CAQIECBAg0CAggDSAmCVAgAABAgT6LyCA9N\/YIxAgQIAAAQINAgJIA4hZAgQIECBAoP8C\/Q8g\/T8Gj0CAAAECBAgUTEAAKViH2V0CBAgQILAZgby3EUDy3kP2jwABAgQIlFBAAClhpzokAgQIECCQdwEBJO89ZP8IECBAgEAJBQSQEnaqQyJAgAABAnkXEEDy3kP2jwABAgQIlFBAAClhpzokAgQIECCQdwEBJO89ZP8IECBAgEAJBQSQEnaqQyJAgAABAnkXEEDy3kP2jwABAgQIlFBAAClhpzokAgQIECCQdwEBJO89ZP8IECBAgEAJBQSQEnaqQyJAgAABAnkXEEDy3kP2jwABAgQIlFCghAGkhL3kkAgQIECAQMkEBJCSdajDIUCAAAECQxFo80EFkDbBNCdAgAABAgS6FxBAuje0BQIECBAgQKBNAQGkTTDNCRAgQIAAge4FBJDuDW2BAAECBAgQaFNAAGkTTHMCBAgQIECge4FSBJCZmZl08+bNrMT0ZliOHDmSrl+\/nuJ+M+21IUCAwAYCFhEg0KZA4QNIBIjRAet55wAAEABJREFU0dF05syZrMR01G3ksHfv3vTuu++mrVu3btTMMgIECBAgQKBPAoUPIAcOHEiPHz9OCwsLaXZ2Ni0vL6eo28jrrbfeSjt37kyrq6sbNbOMAIHNCmhHgACBNgUKH0B2796dnjx5kpaWlp4fetQ9n2mYGB8fT2+++Wa6du1awxKzBAgQIECAwKAECh9AAurhw4dxl5X66ayi4ebtt99O9+7dS1988UXDkuazIyMjqVa2bduWlM4MtmzZkp3y2r59exkNB35MPDsbh+s9f3nyXG9s5KE+xmfzV6hi15YigGy2C+LakG9\/+9vpwoULm10lnT9\/Ps3NzWXl5MmTaWxsTOnAIK7N2b9\/f4p7ht2PoXDk2b1jbSzy7J1lmPLsveeuXbs2\/bpVlIalCCD1p1zqpxs74fDhw+nvf\/\/7C6drGts0zk9PT6fJycmsXLp0Kd2+fVtpNNjE\/N27d9P9+\/fTnTt3+G3Cq9U449nb5yFPnq2ec8NcHuPz0aNHjS9PhZ8vfABpdsqlWV1c+7Fnz5509OjR7Ou6x48fTzt27Ehxf+zYsXU7cnFxMdXKgwcP0srKitKhwdOnT9l1aNds3PHs7XORJ89mz7O81JXxSxOFDyC3bt1KESzi9EqUmI66xkQxPz+fDh06lA4ePJiV+NpuXLwa9+fOnWts3s68tgQIECBAgECbAoUPIPHV2\/iEIj7JiBLTURcO8XsfV69eTRt9whHtFAIECBAgQGCwAt0HkMHub9NHm5qayj7ViE83YrrWKL6aOzExkZp9whEhJT4Riftae\/cECBAgQIDAYARKEUAGQ+VRCBAgQIBAfgSKvicCSNF70P4TIECAAIECCgggBew0u0yAAAECBIouIIAUvQftPwECBAgQKKCAAFLATrPLBAgQIECg6AICSNF70P4TIECAAIECCgggBew0u0yAAAECBIouIIAUvQftPwECBAgQKKCAAFLATrPLBAgQIECg6AICSNF70P4TIECAAIECCgggBew0u0yAAAECBIouIIAUvQftPwECBAgQKKCAAFLATrPLBAgQIECg6AICSNF70P4TIECAAIECChQwgBRQ2S4TIECAAAECLwgIIC9wmCFAgAABAgSaCvS4UgDpMajNESBAgAABAq0FBJDWRloQIECAAAECPRYQQHoManMECBAgQIBAawEBpLWRFgQIECBAgECPBQSQHoPaHAECBAgQINBaQABpbaQFAQIECBAg0GMBAaTHoDZHgAABAgQItBYQQFobaUGAAAECBAj0WEAA6TGozREgQIAAAQKtBQSQ1kZaECBAgAABAj0WEEB6DGpzBAgQIECAQGsBAaS1kRYECBAgQIBAjwUEkB6D2hwBAgQIECDQWkAAaW2kBQECBAgQINBjAQGkx6A2R4AAAQIECLQWaB1AWm9DCwIECBAgQIBAWwICSFtcGhMgQIAAgcEIlP1RBJCy97DjI0CAAAECORQQQHLYKXaJAAECBAiUXUAAKXsPOz4CBAgQIJBDAQEkh51ilwgQIECAQNkFBJCy97DjI0CAAAECORQQQHLYKXaJAAECBAiUXUAAKXsPOz4CBAgQIJBDAQEkh51ilwgQIECAQNkFBJCy97DjI0CAAAECORQQQHLYKXaJAAECBAiUXaAUAWRmZibdvHkzKzG9XqeNj4+n69evZ+2i\/dWrV9PevXvXa66eAAECBAgQ6JNA4QPIkSNH0ujoaDpz5kxWYjrqGr0iaJw4cSItLi6mgwcPpqNHj2ZNTp8+nd3n6ca+ECBAgACBsgsUPoAcOHAgPX78OC0sLKTZ2dm0vLycoq6x45aWltLExESamprKFsX8vXv30o4dO3wKkom4IUCAAAECgxPIYQBp7+B3796dnjx5kiJQ1NaMutp0t\/cjIyOpVrZt25aUzgy2bNmStm7dmrZv386wB+OIZ2fjcL3nL0+e642NPNTH+Oz2tSyP67+Ux51qd58ePnz4fJX66eeVTSbiepA4XROfgtSHl8am58+fT3Nzc1k5efJkGhsbUzowCOv9+\/dnp8sYdj+GeHZvWD8OefKsHw95m47xuWvXrsaXp97PD3iLpQgg7ZrVrgeJUzcXLlzYcPXp6ek0OTmZlUuXLqXbt28rHRjcvXs33b9\/P925c4dfB36N445nb5+HPHk2PsfyNB\/j89GjRxu+VhVxYSkCSP0pl\/rpZh0S4ePjjz\/OFn344YcvnLrJKhtu4qLVWnnw4EFaWVlROjR4+vQpuw7tmo07nr19LvKsvGeu\/z6trq42vDoVf7bwAaTZKZdmddFVtfAR14zEBakbnXqJ9goBAgQIECDQH4HCB5Bbt26lPXv2pPjqbZSYjrpmXKdPn86qa\/fZjBsCBAgQSIkBgQELFD6AxFdv4xTJ8ePHU5SYjrpwjE884sfGjh07luKi0wgnUa5cufL8x8jih8liWbRXCBAgQIAAgcEIFD6ABFP8tkf8uFiUmI66KHGKJU61nDt3Ls3Pz6dDhw5lP0IW7Wol6mJZtFcIEKisgAMnQGDAAqUIIAM283AECBAgQIBAlwICSJeAVidQCgEHQYAAgQELCCADBvdwBAgQIECAQEoCiFFAICUGBAgQIDBgAQFkwOAejgABAgQIEPAJiDEQAgoBAgQIEBiwgE9ABgzu4QgQIECAAAGfgMQYUAgQIECAAIEBC\/gEZMDgHo4AAQIECBCIT0AoECBAgAABAgQGLOATkAGDezgCBAgQIBACVS8CSNVHgOMnQIAAAQJDEBBAhoDuIQkQIECAQNUFBJCqjwDHT4AAAQIEhiAggAwB3UMSIECAAIGqCwggVR8Bjp8AAQIECAxBQAAZArqHJECAAAECVRcQQKo+Ahw\/AQIECBAYgoAAMgR0D0mAAAECBKouIIBUfQQ4fgIECBAgMAQBAWQI6B6SAAECBAhUXUAAqfoIcPwECBAgQGAIAgLIENA9JAECBAgQqLqAAFL1EeD4CRAgQIDAEASGEECGcJQekgABAgQIEMiVgACSq+6wMwQIECBAoE8COdusAJKzDrE7BAgQIECgCgICSBV62TESIECAAIGcCQggOesQu0OAAAECBKogIIBUoZcdIwECBAgQyJmAAJKzDrE7BAgQIECgCgICSBV62TESIECAAIGcCQggOesQu0OAAAECBKogIIBUoZcdIwECBAgQyJmAAJKzDrE7BAgQIECgCgICSBV62TESIECAAIGcCQggOesQu0OAAAECBKogIIBUoZcdIwECBAgQyJmAAJKzDrE7BAgQIECgCgJVCCBV6EfHSIAAAQIECiUggBSqu+wsAQIECBAoisDG+ymAbOxjKQECBAgQINAHgcoFkJmZmXTz5s2sxHQfTG2yicA3v\/nN9OMf\/zi9\/PLLTZaqaleAZ7tiG7fnubFPu0t5fi3Wq9uyelYqgBw5ciSNjo6mM2fOZCWmo65Xg8R21heI4BEBZP0WlrQjwLMdrdZtebY2aqcFz3a0Wrctq2elAsiBAwfS48eP08LCQpqdnU3Ly8sp6lp3vxYECBAg0J6A1gQ2FqhUANm9e3d68uRJWlpaeq4Sdc9nmkyMjIwkpXuDGi3L7i3DkGdvHMMyCk+eMQ7yWmrjs2z3lQog0XkPHz6Mu6zUT2cVdTf\/\/ve\/0+LiYjp\/\/nyam5tTujQIx+CNe57dj6dw5Nm9Y20s9sOztu0q3vPs3diM8ROe8XoUr0vxvC9LqVwA2WzHRUdPT0+nyclJhYExYAwYA8bAUMdAvB5t9vWrKO0qF0DqT7nUTzfrsAghkTqVxezTIA4cNj8GWLEyBno5BuL1qNnrVJHrKhVAmp1yaVZX5A617wQIECBAoAgClQogt27dSnv27Enx1dsoMR11Rego+1gsAXtLgAABAhsLVCqAxFdv4yOx48ePpygxHXUbE1lKgAABAgQI9FqgUgEk8KamptLBgwezEtNRp\/RawPYIECBAgMDGApULIBtzWEqAAAECBAgMQkAAaaJ8+fLl7N+KiX8z5tixY01abFxV1aVxXc1f\/vKXzO7q1atp796961LUG8c6se66jSu6IEzCJsZhK88aUZhHW\/\/OUU3kxft2TMfHx9P169ez8Rx94G\/Bi5Yx145nfdsY1zEf21A2J1B7bpdpHAogDX0fnRsXp37wwQfpypUr6ac\/\/WmKP0QNzcw2CMST4913303\/+Mc\/0tGjR7Olv\/jFL7L7xpt4cdyxY0fWLk6HxTrvv\/8+5zqodjzrVkthHuO3vs701wLtmEbbEydOZP9cQ4zR+Pej4m+BF82vLeM2jDb7nI+\/ofEc\/\/3vf5+d\/vacD8HNl7D++OOPsy9RbH6t\/LfsQwDJ\/0FvtIdjY2PZH535+fn0xz\/+Mfu3Y77\/\/e9vtIpl\/xV4\/fXX086dO1N8qyh+6v7GjRtp3759TT8FiWtvJiYmnv8kfqzz302k73znO3Gn\/FegHc\/\/Ns\/+jz\/y3\/ve97J\/biCrcPOCQDum0Xb79u3pN7\/5TbaNuFj90KFD2b8hlVW4SWG02ed87bn9xRdfZHKe8xnDpm4i9P72t7\/N2sY\/JZJNlORGAKnryEiZ8c688bdBXn311bpWJpsJfOtb38qqP\/vss+w+buKP065du2JSaVOgE89f\/vKX6W9\/+1sWmtt8uEo0b8c0\/pHKZ8+epS+\/\/LISNp0cZDuetb8LtXXCt\/YPg3by2FVaZ2VlJf36179OH330UevDLlgLAaRJh33++edZbbyTL1vizA6sTzfxB6X2Bzve6ayurm7qkQ4fPpy9aC4sLGyqfVUateMZ75K2bt2a\/vznP1eFp6PjbMc0nvunT592DcgG0pv1jE+Uf\/7zn6c333wz84xfoa7\/FHSDh6j8oj\/96U8pShkhBJAy9mqBjimuB\/nud7+bfve73z0\/JVOg3c\/FrsYndz\/72c\/SH\/7wB+\/Ye9gjr732Wvr000+zaxbierB33nkn+xHDHj5EZTYVATlOI9y4cSPzDNe4wDdOG\/YQwaYKJiCANOmw2imX+MMep2SaNFHVRKD+lEt81BrvyJs0e14V4eMHP\/hBin\/pMc6xP19gIhPYrOdbb72V4tMmhhnbhjebNY2NLC8vZ9eBxXRcD\/bVV1+lOHUQ88rXApv1DLfwC8dYM+7j05O33347ZpWKCgggdR2\/3imX2imZuqYmGwSanXKJPzC1UzINzVOEj9HR0RTfNPDC2aiTUjueceF0vFuPr4rGO\/X4FswPf\/jDdPny5bUbrnBNO6brPefXq88F64B3oh3PAe+ahyuIgADS0FHx0WC8MMZHg\/HOMhL+P\/\/5z4ZWZhsF4vqNuGgv3tHEJ0dxrvfevXtNT6vEV53jk4+LFy+mODfcuC3zKbXj+d5772Ufa8fXReMr0PHO\/a9\/\/WuKepb\/E2jHNJ7z8dyPvwGxhbiP+aiPeaW9MRrfennllVdSOIZd3Md81Me8Uk0BAaSh38+dO5d9Dffs2bPZ71Rcu3bNi2SDUbPZ+PQoruOIYHn4O84AAAHcSURBVBHvwqPNhQsX4i4r8YlH7R15vGOP0zPx7\/HEu\/ZaiWCSNXaTBbfNeuLKBFretDNGIxifOnUq+x2gGJ9x\/YfA\/CJxO57xKWf8BkgE5JqnU68velZxTgBp0uvxzjHeTUaJQNKkiaomAvFH5kc\/+lH2brzxCvf47Y9wjdXiPmwbC+vQ+V\/ZrOf\/1khZcAn78K6vN\/21QDumEULitz9inMa4jnW\/3orbmkCYhE0YxbiLUFJbFmMwnuu1+Xh+R7sosU6sW1vmvrVAbTyGY+vWxWghgBSjn+wlgY0FLCVAgEDBBASQgnWY3SVAgAABAmUQEEDK0IuOgQABAgQIFExAAClYh9ldAgQIECBQBgEBpAy96BgIECBAgEDBBASQgnWY3SVAgAABAmUQKEMAKUM\/OAYCBAgQIFApAQGkUt3tYAkQIECAQK8EutuOANKdn7UJECBAgACBDgQEkA7QrEKAAAECBAh0JyCAdOdnbQIECBAgQKADAQGkAzSrECBAgAABAt0JCCDd+VmbAAECBAgQ6EBAAOkAzSoECBAgQIBAdwICSHd+1iZAgAABAgQ6EBBAOkCzCgECBAgQINCdgADSnZ+1CRAgQIAAgQ4EBJAO0KxCgAABAgQIdCfw\/wEAAP\/\/x5egNgAAAAZJREFUAwBNvWIev16yiwAAAABJRU5ErkJggg==","height":337,"width":560}}
%---
