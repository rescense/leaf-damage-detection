function [imgBorders, leafBorder, coinBorder] = TaskF(img, leafClosed, coinClosed)
% TASK F
% Apply morphological gradient to closed coin and leaf
leafBoundary = leafClosed & ~imerode(leafClosed, strel('disk',20));
coinBoundary = coinClosed & ~imerode(coinClosed, strel('disk',20));

% Choose border colour
borderColor = uint8([232 145 185]);

% Boundaries on cleaned binary leaf mask
leafBorder = uint8(leafClosed) * 255;
leafBorder = repmat(leafBorder,[1 1 3]);

for c = 1:3
    ch = leafBorder(:,:,c);
    ch(leafBoundary) = borderColor(c);
    leafBorder(:,:,c) = ch;
end

% Boundaries on cleaned binary coin mask
coinBorder = uint8(coinClosed) * 255;
coinBorder = repmat(coinBorder,[1 1 3]);

for c = 1:3
    ch = coinBorder(:,:,c);
    ch(coinBoundary) = borderColor(c);
    coinBorder(:,:,c) = ch;
end

% Copy original image
imgBorders = img;
% Colour the binary borders
for c = 1:3
    channel = imgBorders(:,:,c);
    channel(leafBoundary) = borderColor(c);
    imgBorders(:,:,c) = channel;
end
for c = 1:3
    channel = imgBorders(:,:,c);
    channel(coinBoundary) = borderColor(c);
    imgBorders(:,:,c) = channel;
end
figure('Name','Task F','NumberTitle','off');
tiledlayout(1,3,'TileSpacing','compact','Padding','compact');
nexttile;
imshow(leafBorder);
title('Boundary around Cleaned Leaf Binary Mask');
nexttile;
imshow(coinBorder);
title('Boundary around Cleaned Coin Binary Mask');
nexttile;
imshow(imgBorders);
end