% Save figure 
function saveFig(figHandle, outRoot, subFolder, fileName)
  % SAVEFIG - Save a figure handle to a specified folder with high resolution
  %
  % Input arguments:
  % figHandle - handle to figure (uses gcf if empty)
  % outRoot   - root output directory
  % subFolder - subdirectory under outRoot
  % fileName  - output filename (including extension)
    if nargin < 1 || isempty(figHandle)
        figHandle = gcf;
    end
    outDir = fullfile(outRoot, subFolder);
    % Ensure the output directory exists
    if ~exist(outDir, 'dir')
        mkdir(outDir);
    end
    % Write the figure to file at 300 DPI
    exportgraphics(figHandle, ...
        fullfile(outDir, fileName), ...
        'Resolution',300);
end
