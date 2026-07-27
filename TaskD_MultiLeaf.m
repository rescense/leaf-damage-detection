function leafClosed = TaskD_MultiLeaf(img, imgName, outRoot, leafMaskRaw)
% Close gaps in leaf and coin, smaller disk used to preserve leaf damage
SE = strel('disk',13);
leafClosed = imclose(leafMaskRaw, SE);

% Closed segmented mask in 3 channel - RGB
rgbClosed = repmat(leafClosed, [1 1 3]);
rgbClosedU = img;
rgbClosedU(~rgbClosed) = 0;

fig = figure('Name',['Task D - ' imgName],'NumberTitle','off');
tiledlayout(1,3,'TileSpacing','compact','Padding','compact');
nexttile;
imshow(leafMaskRaw);
title('Raw Leaf Mask');
nexttile;
imshow(leafClosed);
title('Closed Leaf Mask');
nexttile;
imshow(rgbClosedU);
title('Closed Mask RGB');

% Save figure to folder
saveFig(fig, outRoot, 'TaskD', ...
    sprintf('%s_TaskD.png', imgName));
close(fig);
end