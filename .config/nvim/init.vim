set number

set termguicolors

try
  colorscheme matugen
catch
  colorscheme forrest
endtry

augroup MatugenReload
  autocmd!
  autocmd Signal SIGUSR1 silent! colorscheme matugen
augroup END
