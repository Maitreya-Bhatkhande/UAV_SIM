function scenario = buildMaze()
scenario = uavScenario("UpdateRate",5,"ReferenceLocation",[0 0 0]);

wallHeight = [0 3];   % 3m tall walls (8ft clearance rule ~2.4m, adjust as needed)
gray = [0.6 0.6 0.6];

% Helper: add a straight wall segment as a thin rectangle
    function addWall(x1,y1,x2,y2)
        thickness = 0.25;
        if x1==x2   % vertical wall
            verts = [x1-thickness y1; x1+thickness y1; x1+thickness y2; x1-thickness y2];
        else        % horizontal wall
            verts = [x1 y1-thickness; x2 y1-thickness; x2 y1+thickness; x1 y1+thickness];
        end
        addMesh(scenario,"polygon",{verts,wallHeight},gray);
    end

% Entry corridor: 1.2m wide, running along Y from (0,0) to (0,4)
addWall(-0.6,0, -0.6,4);
addWall( 0.6,0,  0.6,4);

% Room 1: 2x2m at the end of the corridor
addWall(-0.6,4, -0.6,6);   % left wall (with gap for entry)
addWall( 2.6,4,  2.6,6);   % right wall
addWall(-0.6,6,  2.6,6);   % back wall

% Turn corridor: 1.2m wide, running along X from room 1 to room 2
addWall(2.6,4.4, 6,4.4);
addWall(2.6,5.6, 6,5.6);

% Room 2 / exit area
addWall(6,4.4, 6,7.4);
addWall(8,4.4, 8,7.4);
addWall(6,7.4, 8,7.4);
end

%[appendix]{"version":"1.0"}
%---
