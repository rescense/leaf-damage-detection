function TaskE(img, leafClosed, coinClosed)
% TASK E
plotRGBHistogram(img,leafClosed, 'Normalised RGB Histogram - Leaf');
plotRGBHistogram(img, coinClosed, 'Normalised RGB Histogram - Coin');
end