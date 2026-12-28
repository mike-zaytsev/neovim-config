{
  pkgs,
  appName,
  blink-cmp-plugin,
}:
pkgs.writeTextDir "${appName}/lua/config/nix_plugins.lua" ''
  return {
      "${pkgs.vimPlugins.plenary-nvim}",
      "${pkgs.vimPlugins.nvim-web-devicons}",
      "${pkgs.vimPlugins.nvim-nio}",
      "${pkgs.vimPlugins.telescope-nvim}",
      "${pkgs.vimPlugins.telescope-ui-select-nvim}",
      "${pkgs.vimPlugins.telescope-file-browser-nvim}",
      "${blink-cmp-plugin}",
      "${pkgs.vimPlugins.lualine-nvim}",
      "${pkgs.vimPlugins.catppuccin-nvim}",
      "${pkgs.vimPlugins.vim-moonfly-colors}",
      "${pkgs.vimPlugins.nightfly}",
      "${pkgs.vimPlugins.rustaceanvim}",
      "${pkgs.vimPlugins.cmake-tools-nvim}",
      "${pkgs.vimPlugins.nvim-dap}",
      "${pkgs.vimPlugins.nvim-dap-ui}",
      "${pkgs.vimPlugins.typescript-tools-nvim}",
      "${pkgs.vimPlugins.nvim-lspconfig}",
  }
''
