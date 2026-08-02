function [ranges, angles] = fcn(ptCloudObj)

pointCloud = ptCloudObj.Location;

% Point cloud dimensions
[numBeams, numAzimuths, ~] = size(pointCloud);

% ----- Tunable parameters -----
horizontalBeam = round(numBeams/2);   % Middle beam
beamWindow = 2;                       % Use ±2 neighboring beams

% Preallocate
ranges = zeros(numAzimuths,1,'single');
angles = zeros(numAzimuths,1,'single');

% Beam limits
startBeam = max(1, horizontalBeam-beamWindow);
endBeam   = min(numBeams, horizontalBeam+beamWindow);

for az = 1:numAzimuths

    bestRange = single(inf);
    bestAngle = single(0);

    for beam = startBeam:endBeam

        x = pointCloud(beam,az,1);
        y = pointCloud(beam,az,2);

        % Ignore invalid returns
        if isnan(x) || isnan(y)
            continue;
        end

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
