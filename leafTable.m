function [leafTable, damagePct] = leafTable(imgName, GLI_leaf, L, stats,numLeaves)
    % Damage percentage for table
    % Preallocate per-leaf arrays
    damagePct = zeros(numLeaves,1);
    majorLen = zeros(numLeaves,1);
    minorLen = zeros(numLeaves,1);
    perimLen = zeros(numLeaves,1);
    areaPixels = vertcat(stats.Area);   % from regionprops

    for i = 1:numLeaves
        % Mask for this leaf
        leaf_i_mask = (L == i);
    
        % Damage metric (holes) calculations for table
        % Fill interior holes to estimate recovered area for damage calculation
        leaf_i_filled = imfill(leaf_i_mask, 'holes');
        % Count foreground pixels before and after filling
        areaOrig = nnz(leaf_i_mask);
        areaFilled = nnz(leaf_i_filled);
        % Loss is additional area from filling (clamped to zero)
        loss = max(areaFilled - areaOrig, 0);
        % Damage percentage relative to filled (non-zero when holes present)
        damagePct(i) = 100 * loss / areaFilled;
        % Lengths & perimeter in pixels
        majorLen(i) = stats(i).MajorAxisLength;
        minorLen(i) = stats(i).MinorAxisLength;
        perimLen(i) = stats(i).Perimeter;
    end

    areaPixels = round(areaPixels); % pixels to int
    GLI_leaf = round(GLI_leaf, 3); % 3 d.p.
    damagePct = round(damagePct, 2); % %
    majorLen = round(majorLen, 1); % px
    minorLen = round(minorLen, 1); % px
    perimLen = round(perimLen, 1); % px
    
    % Build table and rank leaves
    leafID = (1:numLeaves)';
    
    % One image-name string per leaf
    imgCol = repmat({imgName}, numLeaves, 1);
    leafTable = table(imgCol, leafID, areaPixels, GLI_leaf, damagePct, ...
        majorLen, minorLen, perimLen, ...
        'VariableNames',{'ImageName','LeafID','AreaPixels','GLI','DamagePct', ...
        'MajorAxisPXL','MinorAxisPXL','PerimeterPXL'});
end