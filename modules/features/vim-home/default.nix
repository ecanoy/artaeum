{...}: {
  flake.homeModules.vim = {
    programs.vim = {
      enable = true;
      extraConfig = ''
        filetype plugin indent on
        set expandtab
        set shiftwidth=4
        set softtabstop=4
        set tabstop=4
        set number
        set relativenumber
        set smartindent
        set showmatch
        set backspace=indent,eol,start
        syntax on
      '';
    };
  };
}
