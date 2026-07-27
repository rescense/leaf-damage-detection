function [L, numLeaves] = TaskE_MultiLeaf(img, imgName, outRoot, leafClosed)
% Label connected components (each leaf gets an ID)
[L, numLeaves] = bwlabel(leafClosed);
for leafIdx = 1:numLeaves
    % Mask for this leaf only
    leafMask_i = (L == leafIdx);

    fig = plotRGBHistogram(img, leafMask_i, ...
        sprintf('Leaf %d - %s', leafIdx, imgName));

    % Save figure to folder
    saveFig(fig, outRoot, 'TaskE', ...
        sprintf('%s_Leaf%02d_TaskE.png', imgName, leafIdx));
    close(fig);
end
end