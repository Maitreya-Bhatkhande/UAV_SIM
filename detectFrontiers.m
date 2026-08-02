function frontierMask = detectFrontiers(map)

%---------------------------------------
% Get occupancy matrix
%---------------------------------------

occ = occupancyMatrix(map);
fprintf("Min occupancy = %.3f\n", min(occ(:)));
fprintf("Max occupancy = %.3f\n", max(occ(:)));

fprintf("Unique values near 0.5:\n");
disp(unique(round(occ(abs(occ-0.5)<0.1),3)));

%---------------------------------------
% Create masks
%---------------------------------------

%freeMask = occ < map.FreeThreshold;
freeMask = occ < 0.5;  

%unknownMask = abs(occ - 0.5) < 1e-3;
unknownMask = abs(occ - 0.5) < 0.02;

%---------------------------------------
% Frontier mask
%---------------------------------------

frontierMask = false(size(occ));

[nRows,nCols] = size(occ);

for row = 2:nRows-1

    for col = 2:nCols-1

        % Only free cells can be frontiers
        if ~freeMask(row,col)
            continue;
        end

        % Examine neighbours
        neighbours = unknownMask(row-1:row+1,col-1:col+1);

        neighbours(2,2) = false;

        % If any neighbour is unknown,
        % current free cell is a frontier
        if any(neighbours(:))

            frontierMask(row,col) = true;

        end

    end

end

%---------------------------------------
% Merge nearby frontier regions
%---------------------------------------
fprintf("Free cells: %d | Unknown cells: %d | Raw frontier pixels (pre-filter): %d\n", ...
    nnz(freeMask), nnz(unknownMask), nnz(frontierMask));

frontierMask = bwareaopen(frontierMask,2);

end

%[appendix]{"version":"1.0"}
%---
