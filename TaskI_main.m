% Notes:
% `close(fig);` may be commented to show figure windows.
% The image-processing loop index can be reduced to avoid processing
% all 25 images during testing.

clear all;
close all;
clc;

outRoot = 'Output';

% List of multi-leaf images
imageFiles = {'1.jpg','2.jpg','3.jpg','4.jpg','5.jpg', ...
    '6.jpg','7.jpg','8.jpg','9.jpg','10.jpg', ...
    '11.jpg','12.jpg','13.jpg','14.jpg','15.jpg', ...
    '16.jpg','17.jpg','18.jpg','19.jpg','20.jpg', ...
    '21.jpg','22.jpg','23.jpg','24.jpg','25.jpg'};

% List of folders
folders = {
    'TaskC'
    'TaskD'
    'TaskE'
    'TaskF'
    'TaskG'
    'TaskH'
    'Cropped_Leaves'
    'Tables'
    };

% If directory doesn't exist - make it
if ~exist(outRoot,'dir')
    mkdir(outRoot);
end

% Loop through folders to make dir
for f = 1:numel(folders)
    mkdir(outRoot, folders{f});
end

allResults = cell(numel(imageFiles),1);

% Coin diameter as scale in mm
COIN_DIAMETER = 25.9;
% Get scale based on a 2 p coin
mmPerPixel = computeMmPerPixel(COIN_DIAMETER);

% Loop thorugh images
for i = 1:numel(imageFiles)
    imgName = imageFiles{i};
    fprintf('\nProcessing %s (%d/%d)\n',imgName,i,numel(imageFiles));
    img = imread(fullfile("images", imgName));

    % Run adapted Tasks C–H for a multi-leaf image
    % Run functions
    leafMaskRaw = TaskC_MultiLeaf(img, imgName, outRoot);
    leafClosed = TaskD_MultiLeaf(img, imgName, outRoot, leafMaskRaw);
    [L, numLeaves] = TaskE_MultiLeaf(img, imgName, outRoot, leafClosed);
    imgBorders = TaskF_MultiLeaf(img, imgName, outRoot, leafClosed);
    [stats, GLI_leaf] = TaskG_MultiLeaf(img, imgName, outRoot, imgBorders, L, numLeaves);
    TaskH_Multileaf(imgName, outRoot, imgBorders, L, numLeaves, mmPerPixel);
    [leafTable, damagePct] = buildLeafTable(imgName, GLI_leaf, L, stats,numLeaves);
    leafDamageAndCrop(img, L, stats, damagePct, imgName, outRoot, numLeaves);

    % Store results
    allResults{i} = leafTable;

    fprintf('Detected %d leaves in %s\n', height(leafTable), imgName);
end

nonEmpty = ~cellfun('isempty', allResults);
masterTable = vertcat(allResults{nonEmpty});

% Sort by AreaPixels - largest first
masterTable = sortrows(masterTable, 'AreaPixels', 'descend');

displayTable = masterTable;

% Convert columns to readable strings
displayTable.AreaPixels = compose('%.0f',masterTable.AreaPixels);
displayTable.GLI = compose('%.3f',masterTable.GLI);
displayTable.DamagePct = compose('%.2f',masterTable.DamagePct);
displayTable.MajorAxisPXL = compose('%.1f',masterTable.MajorAxisPXL);
displayTable.MinorAxisPXL = compose('%.1f',masterTable.MinorAxisPXL);
displayTable.PerimeterPXL = compose('%.1f',masterTable.PerimeterPXL);

fig = figure('Name','All Leaf Metrics – all images', ...
    'NumberTitle','off', ...
    'WindowStyle','docked');

uitable('Parent',fig, ...
    'Data', table2cell(displayTable), ...
    'ColumnName', displayTable.Properties.VariableNames, ...
    'RowName',[], ...
    'Units','normalized', ...
    'Position',[0 0 1 1]);

% Save table
writetable(masterTable, ...
    fullfile(outRoot,'Tables','LeafMetrics_AllImages.csv'));