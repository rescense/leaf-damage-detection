function leafMaskRaw = TaskC_MultiLeaf(img, imgName, outRoot)
% TASK C – Leaf segmentation
% Convert the image to grayscale
imgGray = rgb2gray(img);

% Multiband segmentation (for visualisation)
level = multithresh(imgGray, 2);
segImg = imquantize(imgGray, level);
segRGB = label2rgb(segImg);

% Leaf mask using Otsu threshold
% Bright paper -> high intensity -> background
T = graythresh(imgGray); % Otsu threshold in [0,1]
bw = imbinarize(imgGray, T); % background = 1, leaves = 0 (darker)

leafMaskRaw = ~bw; % invert so leaves = 1
leafMaskRaw = bwareaopen(leafMaskRaw, 500); % remove small speckles

% Segmented mask in RGB
maskRGB = repmat(leafMaskRaw, [1 1 3]);
imgRGB = img;
imgRGB(~maskRGB) = 0;

fig = figure('Name',['Task C - ' imgName],'NumberTitle','off');
tiledlayout(2,3,'TileSpacing','compact','Padding','compact');
nexttile;
imshow(img);
title('Original Image');
nexttile;
imshow(segRGB);
title('Multiband Segmentation');
nexttile;
imshow(leafMaskRaw);
title('Raw Leaf Mask');
nexttile;
imshow(imgRGB);
title('Leaves on Original');

% Save figure to folder
saveFig(fig, outRoot, 'TaskC', ...
    sprintf('%s_TaskC.png', imgName));
close(fig);
end
