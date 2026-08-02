function bestFrontier = selectFrontier(map,frontierCentroids,currentPose)

%-------------------------------------------------------
% No frontier
%-------------------------------------------------------

if isempty(frontierCentroids)

    bestFrontier = [];

    return;

end

%-------------------------------------------------------
% Convert frontier grid locations to world coordinates
%-------------------------------------------------------

worldFrontiers = grid2world(map,frontierCentroids);

%-------------------------------------------------------
% Current robot position
%-------------------------------------------------------

robotX = currentPose(1);
robotY = currentPose(2);

disp("Robot Position Used:");
disp([robotX robotY]);

disp("Candidate Frontiers:");
disp(worldFrontiers(1:min(10,end),:));

%-------------------------------------------------------
% Find nearest frontier
%-------------------------------------------------------

distance = hypot(...
    worldFrontiers(:,1)-robotX,...
    worldFrontiers(:,2)-robotY);

arenaXMin = -1; arenaXMax = 9;
arenaYMin = -1; arenaYMax = 8;

inBounds = worldFrontiers(:,1) >= arenaXMin & worldFrontiers(:,1) <= arenaXMax & ...
    worldFrontiers(:,2) >= arenaYMin & worldFrontiers(:,2) <= arenaYMax;

distance(~inBounds) = Inf;

disp("Distances:");
disp(distance(1:min(10,end)));

% Ignore frontiers too close to current position — these are
% grid artifacts right next to the drone, not real exploration targets
minUsefulDistance = 0.5;
validIdx = distance > minUsefulDistance;

if ~any(validIdx)
    bestFrontier = [];
    return;
end

distance(~validIdx) = Inf;   % exclude them from the min() pick
[~,idx] = min(distance);
bestFrontier = worldFrontiers(idx,:);

end

%[appendix]{"version":"1.0"}
%---
