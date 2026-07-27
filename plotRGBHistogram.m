function fig = plotRGBHistogram(img, mask, plotTitle)

% Extract RGB
R = img(:,:,1);
G = img(:,:,2);
B = img(:,:,3);

% Apply mask
R = R(mask);
G = G(mask);
B = B(mask);

% Bins
edges = 0:256;

% Normalised histograms
hR = histcounts(R,edges,"Normalization","probability");
hG = histcounts(G,edges,"Normalization","probability");
hB = histcounts(B,edges,"Normalization","probability");

% Plot
fig = figure('Name',['Task E - ' plotTitle],'NumberTitle','off');

% Mask preview
subplot(1,2,1);
maskedRGB = img;
maskedRGB(repmat(~mask,[1 1 3])) = 0;
imshow(maskedRGB);
title('Mask used for histogram');

% Histogram
subplot(1,2,2);
plot(0:255,hR,'r','LineWidth',1.5); hold on;
plot(0:255,hG,'g','LineWidth',1.5);
plot(0:255,hB,'b','LineWidth',1.5);
hold off;

xlim([0 255]);
xlabel('Intensity value');
ylabel('Normalised frequency');
title(plotTitle);
legend('Red','Green','Blue');
grid on;
end
