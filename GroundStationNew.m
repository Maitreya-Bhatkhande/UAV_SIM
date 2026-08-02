clear
clc

%% -------------------------------------------------------
% UDP Receivers
%% -------------------------------------------------------

uLidar = udpport("datagram","LocalPort",25000);

uTelemetry = udpport("datagram","LocalPort",25002);

disp("Waiting for LiDAR data..."); %[output:80b24dbe]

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

%----------------------------------------
% Trajectory history
%----------------------------------------

slamHistory = [];
teleHistory = [];
%% -------------------------------------------------------
% Ground Control Station Figure
%% -------------------------------------------------------

figure('Name','Ground Control Station'); %[output:94a15b73]

ax = axes; %[output:94a15b73]

grid(ax,"on"); %[output:94a15b73]
hold(ax,"on"); %[output:94a15b73]

%% -------------------------------------------------------
% Main Loop
%% -------------------------------------------------------

while true %[output:group:4c577bc8]

   %% Receive combined LiDAR packet

if uLidar.NumDatagramsAvailable > 0

    pkt = read(uLidar,1);

    lidarPacket = typecast(uint8(pkt.Data),'single');

    N = numel(lidarPacket)/2;

    if mod(numel(lidarPacket),2) ~= 0
        error("Corrupted LiDAR packet received.");
    end

    fprintf("Received %d ranges and %d angles\n",N,N); %[output:497dfa9a]

    ranges = lidarPacket(1:N);

    angles = lidarPacket(N+1:end);

end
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

                if mod(acceptedScans,10)==0

                    %----------------------------------------------------
                    % Extract scans and estimated poses
                    %----------------------------------------------------
                    [scans,poses] = scansAndPoses(slamObj);

                    fprintf("Total accepted poses = %d\n", size(poses,1)); %[output:0d905c90]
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

                        fprintf("\n==============================\n"); %[output:32160ac4]
                        fprintf("SLAM travelled      : %.2f m\n", slamDistance); %[output:23bab932]
                        fprintf("Telemetry travelled : %.2f m\n", teleDistance); %[output:5ff2cb22]
                        fprintf("==============================\n"); %[output:9270cd98]

                    end

% Decide which pose we're using
if numel(telemetry) == 6
    currentPose = [telemetry(1), telemetry(2), telemetry(4)];
else
    currentPose = poses(end,:);
end

%----------------------------------------
% Store trajectories
%----------------------------------------

slamHistory(end+1,:) = poses(end,1:2);
teleHistory(end+1,:) = currentPose(1:2);
disp("Last SLAM pose:"); %[output:9e637190]
disp(poses(end,:)); %[output:9898a5fb]

disp("Current telemetry pose:"); %[output:1a468f85]
disp(currentPose); %[output:2a65fe50]

%----------------------------------------
% Current pose error
%----------------------------------------

poseError = norm(currentPose(1:2) - poses(end,1:2));

fprintf("Current pose error : %.2f m\n", poseError); %[output:40ce4491]

map = buildMap(...
    scans,...
    poses,...
    slamObj.MapResolution,...
    slamObj.MaxLidarRange);

                    %----------------------------------------------------
                    % Detect frontiers
                    %----------------------------------------------------

                    frontierMask = detectFrontiers(map); %[output:133ba066]

frontierCentroids = clusterFrontiers(frontierMask);

disp("----------------------------------------"); %[output:5f97228b]
disp("Telemetry Pose:"); %[output:60fcc403]
fprintf("Telemetry Pose : X=%.2f  Y=%.2f  Theta=%.2f\n", ... %[output:6ff96615]
    currentPose(1), currentPose(2), currentPose(3)); %[output:6ff96615]

disp("SLAM Pose:"); %[output:022c22b7]
fprintf("SLAM Pose      : X=%.2f  Y=%.2f  Theta=%.2f\n", ... %[output:56ed3588]
    poses(end,1), poses(end,2), poses(end,3)); %[output:56ed3588]

bestFrontier = selectFrontier(... %[output:6c38ffb6]
    map,... %[output:6c38ffb6]
    frontierCentroids,... %[output:6c38ffb6]
    currentPose); %[output:6c38ffb6]


                    %----------------------------------------------------
                    % Figure 2 : Frontier Mask
                    %----------------------------------------------------

                    figure(2)
                    clf %[output:94a15b73]

                    imagesc(frontierMask)

                    axis equal
                    axis tight

                    title(sprintf("Detected Frontiers (%d scans)",acceptedScans))

                    drawnow limitrate

                    %----------------------------------------------------
                    % Ground Control Station
                    %----------------------------------------------------

                    cla(ax); %[output:9cea821e]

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
                    
                    %----------------------------------------
                    % Figure 3 : SLAM vs Telemetry Trajectory
                    %----------------------------------------

                    figure(3)
                    clf

                    plot(slamHistory(:,1), slamHistory(:,2), ...
                        'b-', ...
                        'LineWidth',2);

                    hold on

                    plot(teleHistory(:,1), teleHistory(:,2), ...
                        'r-', ...
                        'LineWidth',2);

                    plot(slamHistory(end,1), slamHistory(end,2), ...
                        'bo', ...
                        'MarkerFaceColor','b');

                    plot(teleHistory(end,1), teleHistory(end,2), ...
                        'ro', ...
                        'MarkerFaceColor','r');

                    grid on
                    axis equal

                    legend('SLAM','Telemetry','Location','best')

                    title('SLAM vs Telemetry Trajectory')

                    drawnow limitrate

                end

            end

        end

        ranges = [];
        angles = [];

    end

    pause(0.01);

end %[output:group:4c577bc8]



%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:80b24dbe]
%   data: {"dataType":"text","outputData":{"text":"Waiting for LiDAR data...\n","truncated":false}}
%---
%[output:497dfa9a]
%   data: {"dataType":"text","outputData":{"text":"Received 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\nReceived 360 ranges and 360 angles\n","truncated":false}}
%---
%[output:0d905c90]
%   data: {"dataType":"text","outputData":{"text":"Total accepted poses = 10\n","truncated":false}}
%---
%[output:32160ac4]
%   data: {"dataType":"text","outputData":{"text":"\n==============================\n","truncated":false}}
%---
%[output:23bab932]
%   data: {"dataType":"text","outputData":{"text":"SLAM travelled      : 0.47 m\n","truncated":false}}
%---
%[output:5ff2cb22]
%   data: {"dataType":"text","outputData":{"text":"Telemetry travelled : 1.80 m\n","truncated":false}}
%---
%[output:9270cd98]
%   data: {"dataType":"text","outputData":{"text":"==============================\n","truncated":false}}
%---
%[output:9e637190]
%   data: {"dataType":"text","outputData":{"text":"Last SLAM pose:\n","truncated":false}}
%---
%[output:9898a5fb]
%   data: {"dataType":"text","outputData":{"text":"   -0.1500   -0.4046    0.1161\n\n","truncated":false}}
%---
%[output:1a468f85]
%   data: {"dataType":"text","outputData":{"text":"Current telemetry pose:\n","truncated":false}}
%---
%[output:2a65fe50]
%   data: {"dataType":"text","outputData":{"text":"    5.0000   -0.6000         0\n\n","truncated":false}}
%---
%[output:40ce4491]
%   data: {"dataType":"text","outputData":{"text":"Current pose error : 5.15 m\n","truncated":false}}
%---
%[output:133ba066]
%   data: {"dataType":"text","outputData":{"text":"Min occupancy = 0.001\nMax occupancy = 0.999\nUnique values near 0.5:\n    0.4000\n    0.4090\n    0.4680\n    0.5000\n    0.5090\n    0.5750\n\nFree cells: 28743 | Unknown cells: 138995 | Raw frontier pixels (pre-filter): 10553\n","truncated":false}}
%---
%[output:5f97228b]
%   data: {"dataType":"text","outputData":{"text":"----------------------------------------\n","truncated":false}}
%---
%[output:60fcc403]
%   data: {"dataType":"text","outputData":{"text":"Telemetry Pose:\n","truncated":false}}
%---
%[output:6ff96615]
%   data: {"dataType":"text","outputData":{"text":"Telemetry Pose : X=5.00  Y=-0.60  Theta=0.00\n","truncated":false}}
%---
%[output:022c22b7]
%   data: {"dataType":"text","outputData":{"text":"SLAM Pose:\n","truncated":false}}
%---
%[output:56ed3588]
%   data: {"dataType":"text","outputData":{"text":"SLAM Pose      : X=-0.15  Y=-0.40  Theta=0.12\n","truncated":false}}
%---
%[output:6c38ffb6]
%   data: {"dataType":"text","outputData":{"text":"Robot Position Used:\n    5.0000   -0.6000\n\nCandidate Frontiers:\n   -4.7000   19.2454\n    3.8000    2.5454\n   -8.3000   11.6454\n   -8.3000   11.2454\n   -7.9000   10.2454\n   -4.6000    5.1454\n   -7.2000    8.5454\n   -7.1000   -4.9546\n   -5.2000  -11.4546\n   -9.3000   -7.2546\n\nDistances:\n   22.0892\n    3.3666\n   18.0788\n   17.8103\n   16.8533\n   11.1880\n   15.2473\n   12.8597\n   14.8950\n   15.7726\n\nChosen Index = 2\n","truncated":false}}
%---
%[output:94a15b73]
%   data: {"dataType":"image","outputData":{"dataUri":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAZgAAAD2CAYAAADrspHLAAAQAElEQVR4AeydX4hd53nuP3wxpSBEkQdJSUUkQZxTOOe0YCmVUoMUcHUlowvHKHhucuUS5AgsiGM49MIXwaCegARqRWiwaW4mVCiGDhl64WOwCk4ie2Ro7YtKJyBNaGWNGbvF6KKdXpwzv89+xq+W1t6z\/6y19lp7P8bPfv9+7\/d+z5r1ffvPjPYju3bt+n+GOfDPgH8G\/DPgn4GqfwYeSf7PDJgBM2AGzEANDPiAqYFUl5wRBrxMM2AG+jLgA6YvPQ6aATNgBszAqAz4gBmVuZaNO3\/+fPrVr371EH7+85+ngwcPDtUttcBQg\/oknz17Nv30pz\/tk9E\/RC+sjTplmdQmXsS1a9fS6dOny4ZU5oPbn\/3sZ1vzMB\/zjsL7OE1pXriKdeAMXor+I0eOpDfeeGPr56UYjzXarGvdrLPNfc5qb30OmFmlZLrW\/eUvfzn99V\/\/dWJDGWRlbDTHjh0bJHWgHG78hYWFgXK7lsTh8qMf\/SjBsXq\/cuVKOn78ePrWt76Vbt++LXft8uTJk2ljYyO9\/vrrW3Nx8JZxz8\/CD3\/4w7Rjx46tXK4512rL0RHl3XffTevr6+mb3\/zm0E+kOrLETrfpA6bTl+\/h5v\/hH\/4hfeMb38hgc7l7927eSM6cObOVzCHCs1rAs22eBRLEz0aDjtSzcDak+GyXjYscoVecDYseyPva176WnzGTC\/rVox\/6oj96+N3f\/V1KbIvFxcW8bq2fjZ4NX\/WWl5cToC5rpSBrwQbMSS5+QA7+H\/\/4x7l3dOXEw2Vubi6dO3cukc94cuibnFgnjscPNL8kvMAPtcgXiJNfBuY8cOBA4lpfv349b7TMD+f\/9m\/\/9tCQP\/7jP84\/E7du3cp8wRtJhw8fRjwE1kE99YLk2sbE2C\/rpyfFyWWMoDUSJ4986vNKUDnUIw7ggzGKkc84Yhziv\/nNb\/Ih\/9RTT+EyWsSAD5gWXYyqW+Hm+9u\/\/dv8zJZnq2wU3LgcHpqLzfG5557r+QrnD\/\/wD1Px2S4bF3Wowc1fFu+1If7BH\/zBtvXoh76oz6uDr3\/966hjY9euXQnwTP\/GjRv5bTvWosLMyUHBhigf8o\/+6I\/yhoxOzre\/\/e30+7\/\/+5g9oQA8DcK3+uCQ4ACIY6hFnFroRRw6dCjR171797ZCrPHChQvp7\/\/+77d8Uvbt25fVlZWVLN955510\/\/79vEZ+RrIzPLz88st5Aw+u9Mwzz2y9LUhfsV96ef7553Ocg4DcOJafxfiEhxjX+cDmIYkOjh49msfTzw9+8IPcG35AfX5G+NnD\/pd\/+RdE6nVA5qAfJsKAD5iJ0N7cpKurq\/mA2blzZ+Kw+OpXv5o3kxdeeGHr2Ss3\/NNPP51eeumlxCsgukPyNs9XvvKVfHNj88qAVyRsgo8\/\/ng+lBjHeD0bpi6bFRsGG5eeHRM\/ceJEog\/yt6vHHMwF0OlpO5CrZ7nI4iGnTZdXNtRiQ6NXemZt6rX4dgvzU5sNmxqs4b\/+67\/S97\/\/\/fyqAR8x+KOuwCHUj2\/lIeGHHr7zne9gZogj\/KBYPydtPuzdu3fzMSVttDyxePbZZxOv3nKg8KD8gjtfm927dxfd2dYa6QPAIfXZ5PlZiHH65hDg4COHXMYAeCKXnwEOj1x88wEfMXiGb8bv2bNnM\/LZ\/\/E6UYefJV6tEeXnjHixJjFjsgz4gJks\/43O\/nu\/93t5E+FGvHjxYv6AlxuaJnptOnq2yzNUNm02YQ4PNoD9+\/cnjdOzYW56bn6ATu2IQeu99dZb+TMMNkveAok1RtV5r5737BnP5sca3nvvvaQ+f\/GLX+QDgwMkbrTMTx+MpQbjB8Gjjz46MN\/ij7raMMU5vBdfVZEH2KS5nmzQa2truCoHvcEVr+7ohberOFiYiJ8BYvACP\/g4CDkEkNiAfMZRg3x8ERoPz\/CtmGzWqJ9Z3k5j3cqRLF43+S0nx8BoB8zk+vXMQzKgDeDTTz9N\/\/7v\/95zNDdw2U3bawCbRHyG2StvUH8V9Tj82NiE+Gqg2Iee7Rf9Tdn9+ObA44DmGT0HBz3xRKD4igz\/KIhvpcXx\/Ix89NFH0ZX1S5cu5Ve7vDLBQe9s9r0OPXIE3iLjMxPe5vqzP\/uzFNeknO0kBxXXlFd55PIE52\/+5m\/yW2jYRnsZ8AHT3mtTSWf8dhGbN88K\/+mf\/imxifB2gt4W4sYFvB3Gs8XipNqI2VzIi2Dj0Walt5U4pHiGyabC5jJuPZ758hZMsc64Ns\/22bypzRzU40NiNi84KttoyRkGH3\/88dB8x\/p6e4lrxTWjN\/Ua84bVdU31mQWf+XBoMEfZz4Dqa6PnIMfHeL0FS2\/wh5+Dh1c6HIh6pcjPH7V5UsLPI3nDgicM\/Pzxs0gNag9bw\/nNMuADplm+a58tvq3CTc6Hw2wc\/PoqNzg3OpsJz0CJC2wKsTnq8JYGmy3jsZWL5BDhMKEucTYYNh6AfufOnQc+A6APDp3f+Z3fyZ8BDVqPPuk39laFzuZNj9RmDtbEqwRqv\/X523Pog4DNjrd+2FBj\/r\/+67+mEr7zW5NFvuM4PjSnH4H+6JPPJnh1E3O5pvBPD2zeMdZL11twXBPm0Lp5K6w4hmvMtSZPiPn0w9uMjMNPDpLDm9\/Yww90vYlhDwoOVH4OqStQi\/r8okasw89qFU8MYk3r4zHgA2Y8\/lo\/mk2JtybYCGiWZ6E8A0QXsHk1gq0DAx388z\/\/c\/rzP\/\/zfChgAza0v\/iLv8ifkVC3GGfOl19+mdSkzzWysfnw29\/+dtt6P\/nJT\/IvJmym53n\/8R\/\/EbVy8IxYb7tQnE2Lt3DEBb5+YHPnMOqXsx3fZWPLxkROi2N0MOjzrWK8aJdds\/gzEPNZo36ZIfpjflm\/V69ezU8w+BVvetdYnoDA+fz8fBrktwPLeqWW6qPrFRiHOf3iM9rBgA+YdlyHsbvgJuftgyLK3voq5mKrAW5o3v+nDhIboOMD6PjKxhCPc3LDY+Pnt4l45cBYauAD6PhUjxxyFfvud7+bPwPotfFzUJDbK6569EE\/mgepsYxnTnLxA3jBj8RmLDViv8xJDqAW46lDHvmMYzxxARs\/YAx+6mAL5OAXYj3lSOoViX7hQn4kdalBPWwBvlkHMVCMKw\/JOpifPKGYj60YknnLxuJnzXAEVwCd+szDGNUiF7vYa6xPXAer3vrDZ7SDgcoPmHYsy12YgdlhgA2YVwm8NclbSrOz8pT\/qJRfBWf9vFqepbV3Ya0+YLpwldyjGdiGAT7v4HMY3i7aJnWqwrzNxtttvFWpV0BTtcCOL8YHTMcvoNufJgZGX4veatLbSqNX6tbIWV13V66SD5iuXCn3aQbMgBnoGAM+YDp2wWK7X\/rSl5JhDvwz8PDPQLxPrE+OgSYPmMmtcgpnZlPh14P5tWLj9fzP1JsH86Cfgb\/6q7\/KT76m8Nbv1JJ8wHTqcn3RLAcMf4X+2sXV9L\/\/1\/\/tHOh7afHDzvUdue76GrreP9eibA38XHFvfHG3WJsUAz5gJsV8RfPefP9+6iJ++eYnaeln9zrZu\/hudA01XOeu9891KF3DB\/crurtcZlwGfMCMy6DHmwEzYAbMQCkDPmBKabHTDJgBM2AGxmWgJQfMuMvweDNgBsyAGWgbAz5g2nZF3I8ZMANmYEoY8AEzJRfSy5hdBrxyM9BWBnzAtPXKuC8zYAbMQMcZ8AHT8Qvo9s2AGTADbWWg\/QdMW5lzX2bADJgBM9CXAR8wfelx0AyYATNgBkZlwAfMqMx5nBloPwPu0AxMlAEfMBOl35ObATNgBqaXAR8w03ttvTIzYAbMwEQZ6PQBM1HmPLkZMANmwAz0ZcAHTF96HDQDZsAMmIFRGfABMypzHmcGOs2AmzcD9TPgA6Z+jktnOHv2bPrVr361hWvXrqXTp0\/n3CNHjqQ33ngjx5DYOeAHM2AGzECHGPABM6GLtW\/fvnTr1q30jW98I+P48ePpypUruZszZ86ku3fvZj8SOwf8YAbMgBnoEAPTesC0\/hLs3bs33bt376E+ebXy5S9\/Oa2srOTY8vJymp+fT\/izww9mwAyYgY4w4ANmAhfq4MGDaceOHaUz79+\/P\/vX1tay5GFubi7Jj22YATNgBrrAgA+YCVyl3bt3p507d6Zjx47lz1n4LOb8+fNbnWxsbKTV1dVsI7Gz4Qcz0AQDnsMMVMSAD5iKiBymDK9GeFWyuLiYP2e5cOFCOnr0aOKD\/2HqkDu\/Zw5hmAEzsMnAo7t9P2zS0Jr\/fcBM4FLwYT4f6l+6dCnPjn3nzp10+PDhbHP4cAhhILHRy\/DiK4+lU8\/uLQvZZwZmjoEnntyVuCdmbuEtXfAjLe2rxrbaW5oP\/cveEuMtMvxlnb92cTW9\/eYnZSH7zMDMMcC9sLT44cytu60L9gEzgSvDW2Hx71uwDxw4kG7cuJGuX7+e1tfX08mTJ3NnSGz82VF4uPn+\/fTxRxsFr00zMJsMcC\/c\/OD+bC6+hav2ATOBi8JbY0tLS+nixYv5Q\/6FhYV09erVrb+DuXz5cuJXlfnwH4k9gTY9pRl4iAE7zMAwDPiAGYatCnM5ZPRHlkhslefVyokTJ\/IvACCxFbM0A2bADHSFAR8wXblS7tMMmAEz0DEGfMDEC2bdDJgBM2AGKmPAB0xlVLqQGTADZsAMRAZ8wEQ2rJsBMzAqAx5nBh5iwAfMQ5TYYQbMgBkwA1Uw4AOmChZdwwyYATNgBh5iwAfMQ5SUO+w1A2bADJiB4RjwATMcX842A1PDwP\/54HtTsxYvpJ0M+IBp53VxV2agNgY4WEBtEzxU2I5ZZcAHzKxeea97JhngYPnT\/\/GXee2S2fCDGaiBAR8wNZDqkmagzQzEQ4Y+sZGGGaiaAR8w4zPqCmagEwzoICl75aJYJxbiJjvDgA+YzlwqN2oGRmeAA4SDBZRV6eUvy7XPDAzKgA+YQZkaI+\/06dNpeXk5HTlyZKsKOt8Jwz\/Jj8RWEB1fWUw5lmZgGAY4QDhkhhnTSK4nmWoGfMDUfHk5XJ5\/\/vk0Nzf3wExnzpxJd+\/ezf8kPxJbCej4+Gf8kdiKWZqBYRngYAEcMsOOHSefOTU+6vJZTj8DPmBqvMbnz59P586dS3fu3HlgFl6h8EViKysr2c+rm\/n5+fwKp18sJ\/vBDAzBgDb2focLMeUNUTrFMdKLknryoYOijc+YTgZ8wNR4XW\/dupUWFhaSDhJNtX\/\/\/qyura1lyQOvcPAD7LIYfsMMDMMAh8eg+XHjlx4leoTq4mOeosSnHOnKkd9yuhnwAVPj9X311VfT7du3S2fY2NhIq6urOYbEzsbmAzq+TTXnYKMbZmAYBtjMydfmjt4L5ADijEMvSmL4BWzloOOPEl1xJCAHCYgb082AD5iOX9\/5PQ9+ttPx5bj9ihioYgPnMKCdosQH8AP0XiCuXqQjAX7Qa+wo\/kd3+34Yhbe6xviAqYvZberqLTHSeFsMGx2g40NHYqOX4cVXGXCcqQAAEABJREFUHkunnt1bFrJvRhlg02YDB6NQwDhqxLGyJWOsTFeeZLFm9JeNH9X3xJO7EvfEqOM9rloGHqm2nKsNwgBvfxXf9sLGD9BjHWz80Sf9tYur6e03P5FpaQYyA9rAs9Hwg+aWZHp0DpmoY+MH+KsA98LS4odVlHKNChjwAVMBicOWuH79elpfX08nT57MQ5HrmzZ+gI6PIBIbP3YRN9+\/nz7+aKPotj2jDGizZvMelQJqFMfLltyuNnkg5qkufnRi6AC9CnAv3PzgfhWlXKMCBnzAVEDiKCUuX76c+FVl\/pgSia066PjKYsqxNANFBti02axBMdakrfnVj+bu5VfccvoY8AHTwDW9dOlSOnHiRIqvQtDx8ceUSGy1go6vLKYcSzPQjwE2d9Avp1dMB0GveNFfnAcbKE\/1ok86Eih3QOm0jjDgA6YjF8ptmoF+DBQ3aTZ10G9MXbHivOoNPzoSRL2uXlx3sgz4gJks\/57dDIzNwKQ3ag4LFkEfktEnnRg6eQAdnzG9DPiAaeG1dUtmoGsMcGDQM5KDA4ktHYmNHx2gA\/wg6thG9xnwAdP9a9j6FXjjqO8SwS2bdX0z9K\/M\/DGDXvAh8UtHgqIfGz+56EhjehjwATM917KyleiGp2AvnVgEeaCfT3GkEPOjrrhkjFn\/jAG4+UybzKPml6QL6UgdGNKx0ckr6viqgau0iQEfMG26GhPupdfNX+bHF6HW8UlnExHwoUeJHvOxAT5yBfmQxhcMRH6+8NavcX2AZqIP6ZL4yEECdGLoSGzp2MZ0MuADZjqv61Cr4mYH3PBIEPViMeJFHzZjAPowoB5gDLJYQzYxcoz0wD+V3yQfZdcAn66RpHxIgB8J1G8vXXHL7jPgA6Zb17DSbrnBgYpK12aAHx3EWPQTk40cFIyLYBxz4EMX8KHLLxvfrAIOxMekOND8kupJkr620xlLDrnSZeMzus+AD5juX8ORVsCNzE0NYgFsYvjQkSDq2MpBL8bwDQtqgLJxmktx2WW5s+ATD02vNfIuHal+pEvSX5lOPn7i0rHRAX5jOhjwATMd13GoVehmZhA6EujmRgJ8RZBPDBRjddiah3mpX7TxzRLEQ1NrZj5Bc+oaSBKPOnlFH3GAn7h0bHSAv1a4eOMM+IBpnPL2TKibm47afIOrN\/qNvcrGNwtgveJikutVH5L0EnV6BPJJJ096jOE3ppMBHzDTeV17rko3Ngm62dEHBWMGza0yT\/PSP3WxgWx80wzWyXqbXCNzaj7NLUkMXZI86UhsxaNODD\/Ab0w3Az5gpub6DrYQ3djc6IONaE8WvYPYEXYX1xLX0AVdHCPhPPYcfdKR5JAbdWz8xmww4ANmNq5zz1VOww3PGrSJ9VxohwOsjTVOYgmaV3KUHsYZO8p8HtMeBnzANHAtTp8+nZaXl9ORI0e2Zjt79mzi+16Ea9euJfJIIO+NN97IcSQ2\/iqhmz5uXuigynmaqsV6utp7P45YE2vrl1N1jDkBdaNUH718ijMu6thth\/urhwEfMPXwulWVQ+P5559Pc3NzWz6Uffv2pVu3biW+8wUcP348XblyhVA6c+ZMunv3bo4hsXOghgdtBNo0sNFBDdPVXrKrfZcRw1q4HmWxunzMqdqaW7Ishi\/GpauG5Wwz4AOmxut\/\/vz5dO7cuXTnzp2HZtm7d2+6d+\/eQ35erfBtlisrKznGK5\/5+fkHXv3kQMUPbAyADYPS6EjZ6F2A+u5Cr9v12PRadK01r2ykfJLRJ12x7dbl+Oww4AOmxmvNK5SFhYWkw0JTHTx4MO3YsUPmA3L\/\/v3ZXltby5IHXv3Ijz00hhjAJgEYwsaBBOgAva0o67utvW7XV5Ncx7ngsGjHXomRIx86kG1pBiIDPmAiGxXrr776arp9+\/ZDVXfv3p127tyZjh07lj9n4XMYXu0ocWNjI62urmYTiZ2Nkof5PQ++9VaSkv\/dKjaGslg\/HxsH0FjpsvuNnWRMfU6yh3Hmhl\/WME6NcccW5y\/2VIyPO19V4x\/dvf39UNVcrrM9Az5gtueo8gxejfCqZHFxMX\/OcuHChXT06NHEB\/\/DTvbiK4+lU8\/u7TuMzQCQxEYB0AcFY0HMpwaIvjbp9Nvm\/npxRc\/03itetZ\/5qFmU+AD+2E\/UibcNTzy5K3FPVNiXS43BwCNjjPXQERngw3w+1L906VKugM3nNIcPH842hw+HEAYSG70Mr11cTW+\/+UlZqNTHBgEIsnkA9EHBWBDzh60Rx9ap02dbe6tz3VXUhjf4U62oy9dGyb2wtPhhG1ubyZ58wLTosvOhf9lbYrxFhr+s1Zvv308ff7RRFtrWx6YBSGRDAeiDgHEg5g4zPo6rU6fHNvbVa8302ytWpb+ME80tyXxRx247uBdufnC\/7W3OTH8+YCZwqXkrLP59C\/aBAwfSjRs30vXr19P6+no6efJk7gyJjT87hngo20SKw2WzkQBsxgH0QaBxg+ROIof+hlnPJHpkziZ6LJsDfpg\/oswX49bNwCAM+IAZhKWKc3hrbGlpKV28eDF\/yM9vml29enXr72AuX76c+FVlPvxHYo\/SApsEG4owaA3GAfKHGVscM8xY5qoT9EY\/dc4xTm16o8dxalQxtg09VLEO12gHAz5gGrgOHCgnTpzIr040HT7+wFLAVoxXK+QTQ2IrNohksyJPkk0DyIcfYG8HxgHyGAPQ+4F8EHMGGRfz69DpqQ19FNdGT\/RW9FdhUxtsV6uu+bebt9txd78dAz5gtmOog\/HiZqENRpI4YGn4APp2YAwgjzEAvRfIBYpvl6+8OiX9tKGPOtdYVrvXmuGjLN8+M1AFAz5gqmCxxTXYQEBskc1GIAaIy4e+HRgDyBtkHLlgkFxq1gn1Ueccg9aGD\/oZNH+UvLL6Zb5RanuMGejHgA+Yfux0PKZNhE0MsBx8Arb8ksQ+9w\/8B5qMAXEcehnIA8Q0J3rToIdJzs96mZ8+0OsE86h+E\/NpLksz4ANmBn4G2FQELVebDn75kPgBOiCOLeDrB\/IBOduNiXnkNw3mp8em521qPq2NdYKm5vU8ZkAM+IAREzMm2XAAy9ZGhA7kRy\/G5MMPsHuBOoA4uQC9iEFyimOqspm7V19VzVFWhzmZuyw2ro\/agPpg3HoePwIDHpIZ8AGTaZjtBzYhEFnABvKhAzYu+ZCykQL+IhgLor+YTxwopxiXv2oZ56y6dlk91lXHnNRlPmoDdMMMTJIBHzCTZL9lc7MpAbWlDUt2USq3LA8fKI6JNuMBeSDG0IkBYgBfXai7vvpmHtYkuwpJTepUXZeahhkYhwEfMOOwN2Vj2agElsaGJWATQ6aUEn7pyGjHPOlIQG4RjAX4yQHoAjGAXYzhqwLUr6t27I95oj2Orn6rrDlOPx5rBooM+IApMjLDdtyotHkhBeICNOFH4ouyqJNHDiCGLWBHkAPwleX0izFmHFCbOcep0W9sFbWpAZiHfpGGGWgrAz5g2nplJtQXm5ZAC1FnY4tQHAmIIQXGSo8x\/AJxYgA9ol9OMRbHjaNTt6yXcWoylprURh8FjAfUAKPU8Jh2MDBLXfiAmaWrPeBa2cgEDWFTK4KY8pDYgDxkLx9+QA4gH6DjB+gRxAE+4gI2\/mjjGweqN06NOJbeqBl9g+qMBYwHg45znhloAwM+YNpwFVrWAxuZEFtjoxPwKydK\/DEHW8AvnTHS8QNs\/AAd4AfoAnEBH\/GijY\/YqKDeuDVGnZtxzA3oA+AzzEDXGPAB07UrNsF+2eiE2AYbofCn\/+Mv8y8AKA9JLnGkIFsy5uED5OIH6PgAekQxjg3IBTF3GF01hhlTzGV+6hT9vWzyAWNArzz7zUAXGPABU+NVOn\/+fP7n+Pln9wHf+6Lpjhw5kvhOGPxI7EFiymmTZCMU1BebpIBPcUl8xJFCtMmLfmL4QNEvmxjAJh9ZtPENA8ar1jDjyGUc49G3A7mAfLBdvuNmoAsM+ICp6SpxmDz++OPphRdeSPyz+4uLi+mZZ55Jp0+fzjOeOXMm3b17N8eQ2Dmw+YCOj3FI7E13p\/5nk4xQ82yiQLZyZBelcslTDB\/AB\/BjA3SAH6BHP\/awoM64NXrNSV3AHKBXnv0zwcDULdIHTE2XlO93id\/l8s4776SNjY20Z8+exKsVvkhsZWUlz768vJzm5+ezv18sJ3f8gU00Qsthk5VeJokLxKmBBPiRRV\/0K4YPkD8MGD\/MOHIZ02sO4oAc0CvPfjPQZQZ8wEzg6u3fvz\/Pura2liUPc3NzCT\/ALovhn1awyUb0Wqdy2JwFcvEjAX5k0YcfHyCODdAHAeMGySeH3LKaxABxUJZjnxmYFgZ8wDR0JZ9++uk8E69kUHg1s7q6ipqQ2NnYfEDHt6k+FMMXMb9nLpqt1kdpjk04YrsabN7FHPmoo1jRJ1vxXpIa2+WSUxzPGEAMFOO2q2Hg0d3TfT9Uw1JzVXzANMA1n8ccO3YsLS0tpevXr1c644uvPJZOPbu30ppdKMYmHVHWMxt6mR+fxqIPC8b2ql30YwPGgGHncv5wDDzx5K7EPTHcKGfXxcAjdRV23c8Y4HBZWFhIfMjP5zKfeVPSW2LYvC2GjQ7Q8aEjsdHL8NrF1fT2m5+UhWbSxyYeAQnYSDZ6ATtCOdE3rE5t1UEH2GDYWs4fjQHuhaXFD0cb3OpR3WzOB0yN143Dhd8cu3DhQoqHC29\/8TZYnBobP0Avi0Wf9Jvv308ff7Qh07IHA2zyEUrjEACyB5XUKo7Dx3j86ADbaI4B7oWbH9xvbkLP1JcBHzB96Rk9yK8jc7hcvXo1Xbly5YFCvE22vr6eTp48mf1IbPwAHR9BJDZ+bKNaBjgEgKpyOAjy9ZKMI5c4EqDjRxpmYNYZ8AFT00\/AoUOH8ttgvD3GH1MK\/PElU16+fDnxq8r4kdj4ATq+shjxKURrlsThIMSmODyE6CcXGwmUI0nMMAOzyoAPmJqu\/EsvvZT\/iJI\/lozAz5S8IuHvZIghsfEDdHxlMeJG8wxweAhxdg6SaCtHMsbIjYgx62ZgGhnwATONV9Vrqo0BDohYnIOk6IvxqJMboRjjI+S3NAMDMdDiJB8wLb44bq09DHAA0A0HBLoQfeijgJpCHK85JGPMuhnoAgM+YLpwldzjxBjQ5s4BQBPY0iXxoxNDHwfU0Xh0IDtK5oqIMetmoC0M+IBpy5VwHz0YmIxbmzcbPMCmk6hjR\/SKMVaI+YPq1AUxHztCMc0jKb+lGZgEAz5gJsG652w1A2zONMgGjsSWjg2KNj6An3x0AR86khjArgPMERHnYF4h+q2bgboY8AFTF7Ou2zkGtPmyQdM8NlI2Or5o4yuCOHnRj082ejGuWJ2SeYU4D71ExJj1bjMw6e59wEz6Cnj+iTOgzVWNYKOzGSMF+WX3k4wty5cfyfiyHPxNgl4i6AnQAzICn2EGBmXAB8ygTDlv6hhg49Si2GClI4u2cot+cnuBXI2LOZTAuKkAABAASURBVPixiUUdXxtAT4BekAJ2BP0XEePWzYAPGP8MdJeBETrXhqih2NKRvTZTxZDDgHrMAYrjYkx6MadNNj2qn7ge+SWJ9YLGW84GAz5gZuM6z\/wqteGxCQJsJMQgo40vgli0h9WpD8rq4AfEkNRGR7YJ9AToSRJdPSPxA\/wRxAT85PQCcWN6GPABMz3X0ispYUAbmULYRR0fG6D8URLD7hUnNiiooXrFMcTkQycPyDdpSU8g9iG7V5\/EAWPIEbAF4hH4lVcmiRuVMNBIER8wjdDsSZpmgM2JOdm8kAI2MSQ+JEAvgjx8veLEhgW1VLfXWOLkAfReeZPy0xfQ\/FGXT5L+gWwk+QI28Qh8QDlR4je6w4APmO5cK3c6AANsVKSxKUmXjQSKIbF7gTjoFR\/Vv11N4vQO0JkHHdlm0GtE7FV+fKwFSEcKykPiUx660T0GfMDUeM34p\/n5J\/cFvoBM06HLj7x27VriO2SIHzlyJL3xxhsJPxIbv9GbATYiQAYSGYGPTQuJHx3ZC+SBXvFx\/dvVpj9AHkBnTnRkV0DfQP1GPfrk1\/qQQDmW3WTAB0xN140D5PHHH08vvPBC\/mf7FxcXE19ApkNk37596datWznGP8t\/\/PjxrS8mO3PmTLp7926OIbFrarPTZdmAQFyENqpevrJ4zEVXzUFyyR8Fqq25etUgDxAnN+rY+LsG1gDoW1J60cYPWCtAN7rDgA+Ymq4VX5HMd7rw3S5M8c477yS+CnnPnj2Yae\/evenevXtZjw+8WuHLxlZWVrJ7eXk5zc\/PJ\/zZMeMPbDKCNiNs6aIn+qKueC9JLrFiPXx1gHk053b1lUs+OkDfblwX46xNfWuN0aeYZR0MVFfTB0x1XA5c6eDBg2nHjh2l+fv378\/+tbW1LHmYm5tL8mPPIthkAGvXRhNtdPyS0mM+ej\/Esf3yqo7R66A1yQX0CtAZi45sG6roS2ts29rcz\/YM+IDZnqNKMp5++ulch1cyu3fvTjt37kzHjh3Ln7PwWQuf1+SEzQde6ayurm5qKSGxszGDD2xQgKVroynaxISYI12xfpKa5CP75dUVG3ZeegUah15Xb1XWVb+D1Iy5XVnfIOuapRwfMA1cbT6P4TBZWlpKvGXGqxFelfC5DJ+\/XLhwIR09ejSRN2w783vmhh3SiXw2F0Czxc1FNnF0SXLRkfiRJSh1kc9YZGlCzU7mZf5hp2EcY+LYqBMDZT78o2LQeuqv1zzb1dlufLHuo7un834orrMrtg+Ymq8Uh8bCwkLiMOFzGaa7cuVK4kP9aN+5cycdPnyYcOLw4RDCQGKjl+HFVx5Lp57dWxbqpI8NB9B82eaCjziSnF46sUFBDXJVE30SYH71Muz8cSw646klYANsZBWgljBoPfUW86mBjQToIObiF4j1whNP7krcE73i9jfLwCPNTjdbs3G48JtjvELRYdKPAT70L3tLjLfI8JeNfe3ianr7zU\/KQp3xaeNA0nTcWLABvhhHxweIy0YfFtRg\/LDj6sinl1HraqzWIrusnnIUK9ry95LUFshhvIA9KGINjaEOepTKQxLrBe6FpcUPe4XtH5eBIcf7gBmSsEHT+XVkDperV69u\/fqxxnLwxL9vwT5w4EC6ceNGfgttfX09nTx5MqcjsXlrLTsKDzffv58+\/mij4O2OqU2EjoubBzF8SCA95uIHxPAPC8YyZtTxjK0a6mnUuqyFGgAd9KpFTr\/YdnHGUl\/ABowD6INCNZBxDPagtbgXbn5wPw63PkEGfMDURP6hQ4fyW128PcaH+AIf5vNqhs9jLl68mD\/kJyceRJcvX078qjJjkNg1tTmRsmwWQJOzgUhHEsMHpEe\/dMXIwzcsNB457Ng681nPuD1RA6gO+iA9Kx\/JGKBx+KT3kjG\/V86g\/lgr6oOOd97kGfABU9M1eOmll\/IfSvIhfgR+puSQiX5s\/IBXK\/wNDXEkNv6ugw0KlG0W+BSTznqlIwE+oWjLP4jUXJKfjWnPI2ujt3E7og41VEs2PkGxoiTey1fmj\/nMA\/CNAtUfZazHtIcBHzDtuRZT2wmbBSguEB+bEJKYdOyiThw\/QCeOHAXU0HjJUerUPYbe6LWKeVRL9WT3q63cmFPmU7xfTDmDSvVXZc1B53ZedQz4gKmOS1cqMFDcHNg0SMHfTyemHHTGCEVb\/lEkc4wyrskxrLeqPqkFqAfQAeuRRAfRJrfoi3FiypEebXzDQuOL8wxbx\/nNMVA2kw+YMlbsG4sBbQ4UQdcmIR27qJMrv3QkeQCdOHIcUIs6kuPUamqs+q1qPuoBOKAmOhJEvcyWL46NOnEBP5A9iCQf0AcYZIxz2suAD5j2XptOdcamANQ0ujYI6djo5KAjsdGRAF1+JJAPfRzE+lXVHKefYcbSL\/0PM2a7XGqSo7qyoy\/GpBMvg+KxjvKIAWwkQO8HciL65TrWTgZ8wLTzunSqKzYBbSplOjH8LAodiQ2wJdEVk5QPexxoDmqgI4dCC5Lhgt5Ble0U62JTXxJdc+LrpZMHFEeP+dgCfunkA2z8ABsZQdzoFgM+YLp1vVrVLZuAGkJnM8CWjo0O0IkB2fiky48ExAB6FVCtOF8VdaelBvwA+GFN6EggHRnjvfQ4Jubgly092vgE5kInDtCN7jHgA6Z712yiHXOzA5pgE0BHYkvHRgfoQHEkNjHpSGz5kfiqArWphay6NnWbRN39Ux+eAOuSjS5EX5mOT7lI7Fgv2oojlYMOijY+o1sMfH7AdKtpd9ssA9zooN+sbBpAeegAGzBWtnQkMYAOyEFWBWpTU7KqupOsw3qYnzUhqwb1AXWZAx1gC0VbfknGSS\/KGKNOtKOuceRIt+wWAz5gunW9Gu1WN7tucGx0gE4z6MiiLR9xUIxjA\/KIA\/QqQf066lbZ4zi1tDbWSR0kQK8KzEFNQE1sJDY6Ejvq0Rf9Rb3Mplav8cSMbjHgA6Zb16vRbrUBcMOjA3SaQEcCfEUbPz5iAB0fiHb0E6sKcY6oV1U\/1pmkrrUh6QM+pWNXBdVVbWzVRi\/65cOPDtAZI72fTZ5AvnTLbjHgA6Zb16vRbtkAuLkBOpOjI0HRhw2UIz3a8klSp2rE2lGvep421INb1kgv0iXxVYFiPc1H7RiTLhnjjMEP0BVD9rKJGd1mwAdMt69frd2XbQZMWNwQ5CMf9IuTC8hDGuMzIC7hHT3KcatTC8Q6mkN+bIAtSX6ZrpxirGiTRw2j2wxsf8B0e33ufkwGuPFVgpseRJ9i+IgBdPmxAT5JxeqQcY6o1zFXm2rCL\/1ozVHiHxXUFVSD2uj40YFsJFCsl84YcgA6QAcag8SPNLrJgA+YGq8b3\/PCP7kPrl27lviOGE135MiRxHfCEENiDxJTTpOSmxxw8wPNjS\/qxEDRJzvG5KtS0o\/miHqVc7S5FmsHWnuU9I0N0IcF46itcej4ZKMD7BjbTmcMOYCx2EhBftmW3WLAB0xN14vD5NSpU4lvs+Sf3f\/1r3+dnnvuuaSD5MyZM+nu3bv5n\/RHYqsVdHyMQ2Ir1rTkhucmB5obH4i+qBMD+CQ1ti7Z1DxD9t94unhAMjlS1wE76tjDgFrKj7p8SPmZB2AjQVEnX35ispHGdDDgA6am63jlypXEd7kgmYJvq0Tu378\/HzJ8kdjKygqutLy8nObn57OfA6hXLCc39NDrhsfPpgDQaUdSOrGijl0nNCdz0E+08c0KWLfWj866ZRd17EGhWtvlk8d8gFxsJHZRx8ZPHB0pG93oPgM+YBq6hnzD5aeffprefffdxCHDtGtra4iMubm57O8Xy4k1P+gG1w2v6aIfHRBDkovElo4E+OqG5mYe9KbmZb42gvXDA0Cnx6KOb1hQC\/QaR6zXPIoV4\/gBfoDeq7793WNgrAOme8ttvmPeKuPzl2PHjqW33nor3b59OzexsbGRVldXs47EzsbmAzq+TTXnYKPXCW5uULzB8QH50ekDW8CHjgTo5DSFOF\/Um5q\/jfOIh3g9ivqofat2HI+P+vgk5Yt29BV12dQwpoMBHzA1X0feIjt+\/Hj+LOaZZ55JfPBf5ZTze+bGKsfND7i5QSwW\/eggxtHxMU4SHX9TYF7NFXX5ZlnqWsBLmS5uiEsfVFIPKL9Yg5h80qMtHxKoDrry5BtGPrp7vPthmLmcuz0DPmC256iSDA6aO3fupMOHD+d6eksMg7fFsNEBOj50JDZ6GV585bF06tm9ZaFtfdzI3NAgJuPHxo8OsAX5saUjsZsEfWneqDfZw+hzNTOyjB9xhVQXUZdvEKn6xVzqKVbUlRvj8iHlRx8WTzy5K3FPDDvO+fUw8Eg9ZV21yMDBgwfTjh070r1790rf9uJtMN4WA+hxPDb+6JP+2sXV9Pabn8gcShZvZDYCIL902UggP5NFHbspFOelr6bm7to84iZyJl2SNaEjhwX1QRyHrXplumKMIY6sAtwLS4sfVlHKNSpgwAdMBSSWleCzF\/6+BUn8qaeeyr8pxm+TXb9+Pa2vr6eTJ08SyhIbP0Avi+XkwsPN9++njz\/aKHiHN7nhudEBOqCKpPz4ijq+JkFP9KA5saVb9mYAziJX6PIhGYkPOQpUg7Gqg6+frhhjqgD3ws0P7ldRyjUqYKCuA6aC1rpdgrfElpaW0rlz5xJ\/TLmwsJCuXr2a8LOyy5cvJ34dmRgSGz9Ax1cWI14H2Aioqxtetnz45Ys68UmAHiYxb1fn5NrBGTKuQT5k9I+qx\/ro1EVSr59OjBxjuhjwAVPj9bx06VL+Q0r+YBJgazpeqfB3MviR2IPElFO1LN7g0WaDAPKhVz3\/oPXogfkBY2SjG\/0ZEGfKkg2H8iGLNr5hQF2gOpL9asT8fnmOdYsBHzDdul61dcsNTnFJ6djaINDxTwrqQ\/NjT7on9VKprLkYnIFe\/ClGG+QgRwF1QHGsfNRGB9KLuba7zYAPmG5fv8q750anKDc9Els69qRAH8ytXrCl4zeGY0D8ScbR8kUZ48Po1FA+10s2Oogx6ZbTw4APmOm5lpWshJsesBEA9EoKj1GEPorD29BXsacu2fAHr1Gq\/+iLOYpHSVyQHxtdEh1gqzY6PmO6GZjAATPdhE7D6rj52QjApNdDL\/RALwBdPnRjdAbgEy4lVSn6FJNUDpI8JDEkNpCOVEy64vjRATFjOhnwATOd13WsVXHzj1WgxsFsSG3ur8al11IaLoucRp9iUaID8kDUi00Skw+dfIAPCdCN6WTAB8x0XtepWBUbEguJm1DUic0a6lgvnMI1kvrSyyTxmIcNyEUCxaMun\/KQgBxjehnwATO917bTK2Pz0aakheCTblktA3ANv0ggvSiZFR8SSC8bo7hi2OiS0rGN6WTAB8x0XtdOr0qbFovQJoRPOn6jegbgF56B9DJZNrPGEGMMEqArJh2\/MRsMtOuAmQ3OvcoRGGBzGmGYhwzJADwDHQplsqykxhBjDFI+SfzSiRvTz4APmOngmc4SAAAMCklEQVS\/xp1aoTYhNiI1jk+6Zf0MwDf895JlHZTlkkcdyajjM6afAR8w03+NO7PCuEmpaflkW\/ZkoLIAB4F4L0omIV4mlasYNroxuwz4gJnda9+qlWszQmoDi3qrmp2BZrgG4j9Klh7tmKcYcXTF0I3ZZMAHzGxe99aumk2ptc3NWGNcCw4LSZYfbfz4okQH5MUYujF7DHTmgJm9SzNbK2ZTAtqYkNizxUL7VqtrEKWuDZKOo0QHyiduzC4DPmBqvPZnz57N3wXD97pcu3Yt6cvHmDLGivEjR44kvqwMPxKbMdMMNiXAGpHeoGCiHeB6xE64NvjKJD5APjlIY3YZ8AFT07XnMDl16lS6cOFC\/k6YX\/\/61+m5555LOiz27duXbt26lWN8J8zx48e3vozszJkz6e7duzmGxK6pzdaUZVMSWtPU1DQy3kK4LhwWklRDL0py8EkqB58xmwz4gKnpuvPNlXyRGJIpbty4gUj79+\/Pcu\/evenevXtZjw8cQHyb5crKSnYvLy+n+fn5rYMpO6f8wRtT+y6wrolkWYeKSZbl2DdbDPiAaeh6Hzp0KH366afp3XffTQcPHkw7duwonVkH0Nra2lZ8bm5u62DacloxA2bADLScgWk4YFpNMW+V8fnLsWPH0ltvvZVu376ddu\/enXbu3Jnw8TkLOH\/+\/NY6NjY20urqaraR2NkoeZjfM1fitcsMzCYDj+72\/dCmK+8DpuarwVtkfL7CZzHPPPNM4sN9XqXwqmRxcTF\/zkLs6NGjOTZsOy++8lg69ezeYYc53wxMJQNPPLkrcU9M5eI6uKhHOthzJ1vmoLlz5046fPhw\/jCfQ+fSpUt5LTGGg8OHQwgdiY1ehtcurqa33\/ykLGSfGdiegSnL4F5YWvxwylbV3eX4gGno2ulzl7IP9tUCsbK3xHiLDL\/yorz5\/v308Ucb0WXdDMwsA9wLNz+4P7Prb9vCfcDUdEX47IW\/YUEyxVNPPZV\/G4zfJuNtMmL8xhgx7AMHDiRi169fT+vr6+nkyZOEssTGnx1+MANmwAx0hIEpP2AmdxV422tpaSmdO3cu\/7HlwsJCunr1an57jLfGiF28ePGhGB1fvnw58avKfPiPxMZvmAEzYAa6xIAPmBqvFgcJf0QpYGs6dPmR2IrxaoW\/ocGPxFbM0gyYATPQFQZ8wHTlSrlPM9AwA57ODIzLgA+YcRn0eDNgBsyAGShlwAdMKS12mgEzYAbMwLgMzO4BMy5zHm8GzIAZMAN9GfAB05ceB82AGTADZmBUBnzAjMqcx5mB2WXAKzcDAzHgA2YgmpxkBsyAGTADwzLgA2ZYxpxvBsyAGTADAzHgA6aEJrvMgBkwA2ZgfAZ8wIzPoSuYATNgBsxACQM+YEpIscsMmIFRGfA4M\/AFAz5gvuDCmhkwA2bADFTIgA+YCsl0KTNgBsyAGfiCAR8wX3AxiDZyzk9\/+tMEVIDvguE7Yfgn+ZHYg8SUY2kGzIAZaDsDPmAauEJ8odjXvva1B2Y6c+ZMunv3buKf5EdiKwEdX1lMOZZmwAyYgbYz4AOm5ivEVyX\/yZ\/8Sbp\/\/4uvceXVCl8ktrKykmdfXl7O33aJH\/SK5WQ\/mIGuMuC+Z44BHzA1X\/Lvfve76be\/\/W1+taKp9u\/fn9W1tbUseZibm0v4AXZZDL9hBsyAGegKAz5garxSvBr56le\/ml5\/\/fWHZtnY2Eirq6vZj8TOxuYDOr5NNedgo5dhfs9cmds+MzCTDDy62\/dDmy68D5jKrsbDhfgs5a233krXr19\/OFiR58VXHkunnt1bUTWXMQPdZuCJJ3cl7olur2J6un9kepbSrpWcPn068bbXL37xi9LGiOntMCS2EtHxYSOx0cvw2sXV9Pabn5SF7DMDM8cA98LS4oczt+62LtgHTE1X5tChQ+nAgQNpcXEx8avI\/BYZ+PnPf57+8z\/\/MxXf9sLmbTGAHtvCxh990m++fz99\/NGGTEsz0EkGqmqae+HmB1\/8Qk1VdV1nNAZ8wIzG27ajXnrppfwryPyqMbh161YC3\/rWt9Lf\/d3fpfX19XTy5MlcB4nNW2kAHR9BJDZ+bMMMmAEz0BUGfMBM6Epdvnw58evIvLpBYqsVdHxlMeVI8iE\/H2x2EXx29N\/+547Uxd7Vc9fX0PX+uQ7FNejesJw8Az5gmrgGm3N85zvfSWBTzf\/ziuTEiRP5VQ4SOwc2H9Dx8coHib3pfuD\/Dz\/8ML333nv5A83zr\/731EWcWvhSp\/uH866voev9l10DPuTn3uAeeeCmsdE4Az5gGqe8mgm5eX74wx+m559\/3jAH\/hko\/Axwb1Rzp7nKOAz4gBmHvQmP5ZDhmZrxXn41Zx6mkoeRri33xoRvT0+\/yYAPmE0S\/L8ZMANmwAxUz4APmOo5dUUzYAbMgBnYZMAHzCYJk\/zfc5sBM2AGppUBHzDTemW9LjNgBszAhBnwATPhCzAL0\/NFa+fPn39gqdj8nQ9Aj0Fs\/AA9xprS+YdK+SI4egD8Cwx89YLmpy\/8AF1+JDZ+gI5vEqBf+qYPwHWIfdAbfoA+aCzmNaXzTy9xPZCa8\/z58\/lfyehC\/+p51qQPmFm74g2vl02NfyInTssm8fjjj6cLFy5koOMjB4ldFiPeBNiYf\/CDH+TfXuJvkRYWFvK0L7\/8cpb9euwXy4MbfKBfvoeINbzwwgv5D3t1kPTrs1+swfa3puJ6fPvb387\/tp+c\/XrsF9N4y2YY8AHTDM8zN4teAczPz6dPPnnwH+Pk32n79NNP07vvvpuuXLmSvysHHyQhe8WIN4Hbt28n\/kkf\/rkf5sP+zW9+k3bs2JHY7Pr12C9GrSbBH\/YC5uSPdfmW1L17P\/uXt\/v12S9Grabx1FNPpZ07dz7w7\/f167FfrOneZ30+HzDt\/QnofGc\/+clP0ve+9730H\/\/xHw+shU2OZ9Zs3ArgQ0f2ihFvA\/r12C82yd458Pnnh1ZWVnIb\/frsF8uDG3yg729+85tpaWnpgVn79dgv9kARG7Uz4AOmdopncwKeMfPqpNfq7927txWKOs5oR53YJMAmx9t2vIrRoRj7ijr9RTvqxCYB3qa8ePFi4pVh\/PqI2FvU6THaUSfWJJ5++ukE7\/EbXjV\/7CvqxKMddWJGcwz4gGmOa8\/UQQZ4S4zPY9icf\/zjH3dwBSn\/G3h8DsMrwx\/96Ef5bb4uLITPUr7yla+kkXjvwgJnoEcfMDNwkdu4RN7GUF9RxxftqBNrEhwubMjM+f3vfz\/p1Qt27Cvq28WITwrLy8v5s4yvf\/3ruYXYd9QJRjvqxJoCX1Xxy1\/+8gHe49yxr6iTE+2oEzOaY8AHTHNce6bPGSh7y0I+yc9Tsyjz5UCNDzpceNbPB\/7xcCnrRz7J2FqZL8ab0vfs2ZOn4svrynqSTzInf\/5Q5vs8VIvgbUk+M+I3+Pg15HPnzuVfskCePXs2lfUjn2RsrMwX49brYcAHTD281ly12+Vv3LiRf2WWt0AAGwk+VoXExg\/Q8RFrEi+\/\/HKeTjIbnz\/QD33RH0DHRxiJjR+g4yPWNPjsBTAvByYflvObZHw+Rk\/0Ro8AHR+5SGz8AB0fsaZAj3xVBW\/tAX5tncMeeenSpUQ\/9EV\/AB0f\/SGx8QN0fMSMZhnwAdMs355tkwE+\/OdfPubZKEDHtxnKv7aMjR+gK0a8CejZMxvT4uLi1h\/z8Yd+xOiHvugPoOOjNyQ2foCOj1jT4HDkV6t5BcA6mB8fkp7ojR4BOr7tYsTbAHqlZ3oH6PjoDYmNH6DjI2Y0y4APmGb5nrnZeGuJt5j0NyUiAJtnpgBdfiQ2foCOr0kUnz3TB+AZNTF6oS98AB2fgI0foMvftBT39AG4DvjUB73hB+jyI7HxA3R8kwQHBPwj1Qd90R9Alx+JjR+g4xMsm2PAB0xzXHsmM2AGzMBMMeADZqYutxdrBsyAGWiOAR8wzXHdzEyexQyYATPQEgZ8wLTkQrgNM2AGzMC0MeADZtquqNdjBszAqAx4XMUM+ICpmFCXMwNmwAyYgc8Y8AHzGQ9+NANmwAyYgYoZ8AFTMaFtLufezIAZMANNMuADpkm2PZcZMANmYIYY8AEzQxfbSzUDZmBUBjxuFAb+PwAAAP\/\/SRNTdAAAAAZJREFUAwAvkzsIgw+1pQAAAABJRU5ErkJggg==","height":337,"width":560}}
%---
%[output:9cea821e]
%   data: {"dataType":"error","outputData":{"errorType":"runtime","text":"Error using <a href=\"matlab:matlab.lang.internal.introspective.errorDocCallback('cla', 'E:\\MATLAB\\toolbox\\matlab\\graphics\\graphics\\cla.m', 20)\" style=\"font-weight:bold\">cla<\/a> (<a href=\"matlab: opentoline('E:\\MATLAB\\toolbox\\matlab\\graphics\\graphics\\cla.m',20,0)\">line 20<\/a>)\nSpecify an axes object or array of axes objects."}}
%---
