clear all;
close all;
clc;

% Call functions
[img, segRGB, leafMask, coinMask, unionMask, unionRGB] = TaskC();
[leafClosed, coinClosed, unionClosed, rgbClosedU] = TaskD(img, leafMask, coinMask);
TaskE(img, leafClosed, coinClosed);
[imgBorders, leafBorder, coinBorder] = TaskF(img, leafClosed, coinClosed);
GLI_leaf = TaskG(img, leafMask, coinMask, imgBorders);
[leafLongMM, leafShortMM, leafAreaMM2, leafPerimMM] = TaskH(imgBorders, leafMask, coinMask);