function mmPerPixel = computeMmPerPixel(COIN_DIAMETER)
    % Compute image scale from reference coin
    % Get coin for scaling pixels with mm
    coin = imread(fullfile("images", "leaf_coin.jpg"));
    % Convert to grayscale
    coinGray = rgb2gray(coin);
    % Multiband segmentation
    level = multithresh(coinGray, 4);
    segCoin = imquantize(coinGray,level);
    
    % Create mask for the coin segment
    coinMaskRaw = (segCoin == 1);
    % Clean coin mask - keep only biggest blob from coinMaskRaw
    cleanCoin = bwconncomp(coinMaskRaw);
    numPixCoin = cellfun(@numel, cleanCoin.PixelIdxList);
    [~, idxC] = max(numPixCoin); % biggest component = coin
    
    coinMask = false(size(coinMaskRaw));
    coinMask(cleanCoin.PixelIdxList{idxC}) = true;
    
    % Get diameter in pixels from the coin mask
    coinMaskDia = regionprops(coinMask, 'EquivDiameter');
    coinDiamPixels = coinMaskDia.EquivDiameter;
    
    % mm per pixel
    mmPerPixel = COIN_DIAMETER / coinDiamPixels;
end