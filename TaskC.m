function [img, segRGB, leafMask, coinMask, unionMask, unionRGB] = TaskC()
% Task C
% Read image
img = imread(fullfile("images", "leaf_coin.jpg"));

% Convert the image to grayscale
imgGray = rgb2gray(img);
% Multiband segmentation (for visualisation
level = multithresh(imgGray, 4);
segImg = imquantize(imgGray,level);

% Apply a colormap to the segmented image for better visualization
segRGB = label2rgb(segImg);

% Create masks for the leaf and coin segments
leafMaskRaw = (segImg == 2);
coinMaskRaw = (segImg == 1);

% Clean leaf mask - keep only biggest blob from leafMaskRaw
cleanLeaf = bwconncomp(leafMaskRaw);
numPixLeaf = cellfun(@numel, cleanLeaf.PixelIdxList);
[~, idxL] = max(numPixLeaf); % biggest component = leaf

leafMask = false(size(leafMaskRaw));
leafMask(cleanLeaf.PixelIdxList{idxL}) = true;

% Clean coin mask - keep only biggest blob from coinMaskRaw
cleanCoin = bwconncomp(coinMaskRaw);
numPixCoin = cellfun(@numel, cleanCoin.PixelIdxList);
[~, idxC] = max(numPixCoin); % biggest component = coin

coinMask = false(size(coinMaskRaw));
coinMask(cleanCoin.PixelIdxList{idxC}) = true;

% Union of segmented masks
unionMask = leafMask | coinMask;

% Union of segmented masks in 3 channel - RGB
maskRGB = repmat(unionMask, [1 1 3]);
unionRGB = img;
unionRGB(~maskRGB) = 0; % zero out background

% TASK C OUTPUT
figure('Name','Task C','NumberTitle','off');
tiledlayout(2,3,'TileSpacing','compact','Padding','compact');

nexttile;
imshow(img);
title('Original Image');

nexttile;
imshow(segRGB);
title('Multiband Segmentation - 4 Bands');

nexttile;
imshow(leafMask);
title('Leaf Binary Mask');

nexttile;
imshow(coinMask);
title('Coin Binary Mask');

nexttile;
imshow(unionMask);
title('Union of Binary Masks');

nexttile;
imshow(unionRGB);
title('Input and Union of Masks');
end