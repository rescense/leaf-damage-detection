function [leafClosed, coinClosed, unionClosed, rgbClosedU] = TaskD(img, leafMask, coinMask)
% Task D
% Close gaps in leaf and coin
SE = strel('disk',60);
leafClosed = imclose(leafMask,SE);
coinClosed = imclose(coinMask,SE);

% Union of closed masks
unionClosed = leafClosed | coinClosed;

% Union of segmented masks in 3 channel - RGB
rgbClosed = repmat(unionClosed, [1 1 3]);
rgbClosedU = img;
rgbClosedU(~rgbClosed) = 0; % zero out background

% TASK D OUTPUT
figure('Name','Task D','NumberTitle','off');
tiledlayout(2,3,'TileSpacing','compact','Padding','compact');

nexttile;
imshow(img);
title('Original Image');

nexttile;
imshow(leafClosed);
title('Closed Leaf Binary Mask');

nexttile;
imshow(coinClosed);
title('Closed Coin Binary Mask');

nexttile;
imshow(unionClosed);
title('Union of Closed Binary Masks');

nexttile;
imshow(rgbClosedU);
title('Input and Union of Closed Masks');
end