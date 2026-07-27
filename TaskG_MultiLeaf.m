function [stats, GLI_leaf] = TaskG_MultiLeaf(img, imgName, outRoot, imgBorders, L, numLeaves)
% TASK G – multiple leaves: centroid, medoid, GLI
stats = regionprops(L,'Centroid','PixelIdxList','BoundingBox', ...
    'Area','MajorAxisLength','MinorAxisLength','Perimeter','Orientation');

% RGB channels
R = img(:,:,1);
G = img(:,:,2);
B = img(:,:,3);

% Preallocate GLI per leaf
GLI_leaf = zeros(numLeaves,1);

% Plot
fig = figure('Name','Task G','NumberTitle','off');
imshow(imgBorders);
hold on;

for i = 1:numLeaves
    % Mask for i-th leaf
    leaf_i_mask = (L == i);

    % Centroid from regionprops
    C = stats(i).Centroid;   % [x, y]

    bb = stats(i).BoundingBox;   % [x y w h]

    % Top-left corner of the leaf
    tx = bb(1);
    ty = bb(2);

    % Leaf ID label
    text(tx, ty - 10, sprintf('Leaf %d', i), ...
        'Color','black','FontSize',12,'FontWeight','bold');

    % Medoid is roughly pixel closest to centroid
    [yy, xx] = find(leaf_i_mask); % pixel coords of this leaf
    coords = [xx, yy];
    d2 = (coords(:,1) - C(1)).^2 + (coords(:,2) - C(2)).^2;
    [~, idxMin] = min(d2);
    medoid = coords(idxMin, :); % [x_med, y_med]

    % Plot centroid (X) and medoid (O) markers
    plot(C(1),C(2),'rx','MarkerSize',10,'LineWidth',1.5);
    plot(medoid(1),medoid(2),'ro','MarkerSize', 8,'LineWidth',1.5);

    % GLI for this specific leaf
    R_leaf = double(R(leaf_i_mask));
    G_leaf = double(G(leaf_i_mask));
    B_leaf = double(B(leaf_i_mask));

    % Compute RGB mean for leaf
    R_mean = mean(R_leaf);
    G_mean = mean(G_leaf);
    B_mean = mean(B_leaf);

    % Compute GLI for leaf from means
    GLI_leaf(i) = (2*G_mean - R_mean - B_mean) / ...
        (2*G_mean + R_mean + B_mean);

    % GLI text near the centroid
    text(C(1)+20, C(2), sprintf('GLI = %.3f', GLI_leaf(i)), ...
        'Color','white','FontSize',10,'FontWeight','bold');
end

hold off;
title('Centroids (X), Medoids (O) and GLI per leaf');
% Save figure to folder
saveFig(fig, outRoot, 'TaskG', ...
    sprintf('%s_TaskG.png', imgName));
close(fig);
end