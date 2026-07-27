function GLI_leaf = TaskG(img, leafMask, coinMask, imgBorders)
% TASK G
leafMask = logical(leafMask);
coinMask = logical(coinMask);

% Compute centroid of each object
centroidsLeaf = regionprops(leafMask, 'Centroid');
centroidsCoin = regionprops(coinMask, 'Centroid');
% Extract centroids for plotting
centroidLeaf = centroidsLeaf.Centroid;
centroidCoin = centroidsCoin.Centroid;

% Get pixel coordinates of each mask
[leafY, leafX] = find(leafMask);
[coinY, coinX] = find(coinMask);
% Compute medoid of leaf
leafCoords = [leafX, leafY];

% Approximate medoid as pixel closest to centroid (O(N); full O(N^2) medoid not feasible)
dLeaf = (leafCoords(:,1) - centroidLeaf(1)).^2 + (leafCoords(:,2) - centroidLeaf(2)).^2;

[~, idxMedoidLeaf] = min(dLeaf);
medoidLeaf = leafCoords(idxMedoidLeaf, :);
% Repeat for coin
coinCoords = [coinX, coinY];

dCoin = (coinCoords(:,1) - centroidCoin(1)).^2 +(coinCoords(:,2) - centroidCoin(2)).^2;

[~, idxMedoidCoin] = min(dCoin);
medoidCoin = coinCoords(idxMedoidCoin, :);

% GLI
% Extract leaf pixels
R = img(:,:,1);
G = img(:,:,2);
B = img(:,:,3);

R_leaf = double(R(leafMask));
G_leaf = double(G(leafMask));
B_leaf = double(B(leafMask));
% Compute RGB mean for leaf
R_mean = mean(R_leaf);
G_mean = mean(G_leaf);
B_mean = mean(B_leaf);
% Compute GLI for leaf from means
GLI_leaf = (2*G_mean - R_mean - B_mean) / (2*G_mean + R_mean + B_mean);

% Plot
figure('Name','Task G','NumberTitle','off');
imshow(imgBorders);
hold on;

% Plot markers again (same as before)
plot(centroidLeaf(1),centroidLeaf(2),'rx','MarkerSize',10,'LineWidth',1,'Color',"red");
plot(medoidLeaf(1),medoidLeaf(2),'ro','MarkerSize',8,'LineWidth',1,'Color',"red");

plot(centroidCoin(1),centroidCoin(2),'bx','MarkerSize', 10,'LineWidth',1,'Color',"green");
plot(medoidCoin(1),medoidCoin(2),'bo','MarkerSize', 8,'LineWidth',1,'Color',"green");

% Add GLI text near the leaf (adjust position as needed)
textPosX = centroidLeaf(1) + 20;
textPosY = centroidLeaf(2);
text(textPosX, textPosY, sprintf('GLI = %.3f', GLI_leaf),'Color','white','FontSize',12,'FontWeight','bold');

hold off;

title('Centroid (X), Medoid (O) and GLI Annotation');
end