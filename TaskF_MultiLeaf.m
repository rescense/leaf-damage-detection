function imgBorders = TaskF_MultiLeaf(img, imgName, outRoot, leafClosed)
% Task F
% Apply morphological gradient to closed leaves
leafBoundary = leafClosed & ~imerode(leafClosed, strel('disk',20));
% Choose border colour
borderColor = uint8([232 145 185]);

% Convert logical mask to 8-bit full intensity image for border painting
leafBorder = uint8(leafClosed) * 255;
% Replicate single channel into RGB image
leafBorder = repmat(leafBorder,[1 1 3]);
% Paint each RGB channel at boundary pixels with the specified border color
for c = 1:3
    ch = leafBorder(:,:,c);
    ch(leafBoundary) = borderColor(c);
    leafBorder(:,:,c) = ch;
end

% Copy original image
imgBorders = img;
% Overlay borderColor on pixels indicated by leafBoundary for each channel
for c = 1:3
    ch = imgBorders(:,:,c);
    ch(leafBoundary) = borderColor(c);
    imgBorders(:,:,c) = ch;
end

fig = figure('Name',['Task F - ' imgName],'NumberTitle','off');
tiledlayout(1,2,'TileSpacing','compact','Padding','compact');
nexttile; imshow(leafBorder);  title('Boundary on Leaf Mask');
nexttile; imshow(imgBorders);  title('Boundary on Original');

% Save figure to folder
saveFig(fig, outRoot, 'TaskF', ...
    sprintf('%s_TaskF.png', imgName));
close(fig);
end