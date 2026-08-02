function centroids = clusterFrontiers(frontierMask)

%-------------------------------------------------------
% Find connected frontier regions
%-------------------------------------------------------

cc = bwconncomp(frontierMask,8);

MIN_CLUSTER_SIZE = 3;

centroids = [];

for k = 1:cc.NumObjects

    pixels = cc.PixelIdxList{k};

    % Ignore tiny noisy clusters
    if numel(pixels) < MIN_CLUSTER_SIZE
        continue;
    end

    % Convert linear indices to row/column
    [rows,cols] = ind2sub(size(frontierMask),pixels);

    % Compute geometric centre
    centerRow = mean(rows);
    centerCol = mean(cols);

    % Distance of every frontier cell to centre
    dist = hypot(rows-centerRow,cols-centerCol);

    % Choose the nearest actual frontier cell
    [~,idx] = min(dist);

    % Store as integer [column row]
    centroids(end+1,:) = [cols(idx) rows(idx)];

end

end

%[appendix]{"version":"1.0"}
%---
