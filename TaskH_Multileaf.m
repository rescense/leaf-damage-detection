function TaskH_Multileaf(imgName, outRoot, imgBorders, L, numLeaves, mmPerPixel)
% Task H
% Label each leaf and get geometry
stats = regionprops(L, ...
    'Centroid','MajorAxisLength','MinorAxisLength', ...
    'Orientation','Area','Perimeter','BoundingBox');

% Plot base image
fig = figure('Name','Task H','NumberTitle','off');
imshow(imgBorders);
hold on;

for i = 1:numLeaves
    C = stats(i).Centroid;
    % Major axis in pixels
    L1_px = stats(i).MajorAxisLength;
    % Minor axis in pixels
    L2_px = stats(i).MinorAxisLength;
    deg = stats(i).Orientation;
    area_px = stats(i).Area;
    perim_px= stats(i).Perimeter;

    % Convert to mm
    leafLongMM = L1_px * mmPerPixel;
    leafShortMM = L2_px * mmPerPixel;
    leafAreaMM2 = area_px * mmPerPixel^2;
    leafPerimMM = perim_px * mmPerPixel;

    % Matlab orientation is in degrees, convert to radians
    rad = -deg * pi/180;

    % Orthogonal annotation lines
    % Direction vectors for major - v1, and minor - v1, axes
    v1 = [cos(rad),  sin(rad)];
    v2 = [-sin(rad), cos(rad)];

    % Endpoints in pixel coords
    P1 = C + (L1_px/2)*v1;
    P2 = C - (L1_px/2)*v1;
    Q1 = C + (L2_px/2)*v2;
    Q2 = C - (L2_px/2)*v2;

    % Draw axes
    line([P1(1) P2(1)],[P1(2) P2(2)],'Color','y','LineWidth',2); % major
    line([Q1(1) Q2(1)],[Q1(2) Q2(2)],'Color','c','LineWidth',2); % minor

    % Text position: near top-left of leaf's bounding box
    bb = stats(i).BoundingBox; % [x y w h]
    tx = bb(1);
    ty = bb(2) - 100; % a bit above the leaf

    % Leaf ID
    text(tx, ty,sprintf('Leaf %d',i),'Color','black','FontSize',10,'FontWeight','bold');

    lineSpacing = 100;

    % measurements
    text(tx,ty + 1*lineSpacing,sprintf('Long = %.2f mm',leafLongMM),'Color','black','FontSize',9,'FontWeight','bold');
    text(tx,ty + 2*lineSpacing,sprintf('Short = %.2f mm',leafShortMM),'Color','black','FontSize',9,'FontWeight','bold');
    text(tx,ty + 3*lineSpacing,sprintf('Area = %.1f mm^2',leafAreaMM2),'Color','black','FontSize',9,'FontWeight','bold');
    text(tx,ty + 4*lineSpacing,sprintf('Perim = %.1f mm',leafPerimMM),'Color','black','FontSize',9,'FontWeight','bold');
end

hold off;
title('Leaf dimensions, area and perimeter (mm) with coin scale');

% Save figure to folder
saveFig(fig, outRoot, 'TaskH', ...
    sprintf('%s_TaskH.png', imgName));
close(fig);
end