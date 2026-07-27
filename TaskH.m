function [leafLongMM, leafShortMM, leafAreaMM2, leafPerimMM] = TaskH(imgBorders, leafMask, coinMask)
% Task H
% Coin diameter as scale bar in mm
COIN_DIAMETER = 25.9;
% Get diameter in pixels from the coin mask
coinMaskDia = regionprops(coinMask, 'EquivDiameter');
coinDiamPixels = coinMaskDia.EquivDiameter;

% mm per pixel
mmPerPixel = COIN_DIAMETER / coinDiamPixels;

% Longest and shortest leaf dimensions
leafMaskDia = regionprops(leafMask,'Centroid','MajorAxisLength','MinorAxisLength','Orientation');

C = leafMaskDia.Centroid;
L1 = leafMaskDia.MajorAxisLength; % Longest dimension
L2 = leafMaskDia.MinorAxisLength; % Shortest dimension
degrees = leafMaskDia.Orientation;

% Convert to mm
leafLongMM = L1 * mmPerPixel;
leafShortMM = L2 * mmPerPixel;

% Matlab orientation is in degrees, convert to radians
radians = -degrees * pi/180;

% Orthogonal annotation lines
% Direction vectors for major - v1, and minor - v1, axes
v1 = [cos(radians), sin(radians)];
v2 = [-sin(radians), cos(radians)];

% Major axis endpoints
P1 = C + (L1/2) * v1;
P2 = C - (L1/2) * v1;

% Minor axis endpoints
Q1 = C + (L2/2) * v2;
Q2 = C - (L2/2) * v2;

% Leaf area in pixels
leafAreaPixels = regionprops(leafMask, 'Area');
leafAreaPixels = leafAreaPixels.Area;
% Convert to mm^2
leafAreaMM2 = leafAreaPixels * mmPerPixel^2;

% Perimeter length in mm
leafPerim = regionprops(leafMask, 'Perimeter');
leafPerimPixels = leafPerim.Perimeter;
leafPerimMM = leafPerimPixels * mmPerPixel;

% Plot
figure('Name','Task H','NumberTitle','off');
imshow(imgBorders);
hold on;

% Draw longest (major) axis line
line([P1(1) P2(1)], [P1(2) P2(2)], 'Color','y', 'LineWidth', 2);

% Draw shortest (minor) axis line
line([Q1(1) Q2(1)], [Q1(2) Q2(2)], 'Color','c', 'LineWidth', 2);

% Position for text (offset from centroid a bit)
tx = C(1) + 20;
ty = C(2) - 20;

lineSpacing = 100;

text(tx, ty, sprintf('Long = %.2f mm', leafLongMM),'Color','black','FontSize',10,'FontWeight','bold');

text(tx, ty+lineSpacing, sprintf('Short = %.2f mm', leafShortMM),'Color','black','FontSize',10,'FontWeight','bold');

text(tx, ty+2*lineSpacing, sprintf('Area = %.1f mm^2', leafAreaMM2),'Color','black','FontSize',10,'FontWeight','bold');

text(tx, ty+3*lineSpacing, sprintf('Perimeter = %.1f mm', leafPerimMM),'Color','black','FontSize',10,'FontWeight','bold');

hold off;
title('Leaf dimensions, area and perimeter (mm) with coin scale');
end