function leafDamageAndCrop(img, L, stats, damagePct, imgName, outRoot, numLeaves)
for i = 1:numLeaves
    % Mask for this leaf
    leaf_i_mask = (L == i);

    % Crop each leaf
    bbox = stats(i).BoundingBox;   % [x y w h]
    cropRGB = imcrop(img, bbox);
    cropMask = imcrop(leaf_i_mask, bbox);

    % Set background to white
    cropRGB(repmat(~cropMask,[1 1 3])) = 255;

    outDir = fullfile(outRoot,'Cropped_Leaves',imgName(1:end-4));
    % Create output directory per image if it doesn't already exist
    if ~exist(outDir,'dir')
        mkdir(outDir);
    end

    outName = fullfile(outDir, ...
        sprintf('%s_leaf_%02d.png', strrep(imgName,'.jpg',''), i));

    % Show damage % on cropped leaf
    figure('Visible','off');
    imshow(cropRGB);
    hold on;

    text(10, 20, sprintf('Damage = %.1f %%',damagePct(i)), ...
        'Color','black','FontSize',10,'FontWeight','bold');

    hold off;

    imwrite(getframe(gca).cdata, outName);
end
end
