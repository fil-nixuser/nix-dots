{
  inputs,
  config,
  pkgs,
  ...
}: {
  imports = [
    inputs.nvf.homeModules.default
  ];

  programs.nvf = {
   enable = true;
    settings.vim = {
      viAlias = true;
      vimAlias = false;
      autopairs.nvim-autopairs.enable = true;
	    clipboard = {
        enable = true;
        providers.wl-copy.enable = true;
      };
		  ui.illuminate.enable = true;
		  ui.colorizer.enable = true;
		  visuals.fidget-nvim.enable = true;
      options = {
        number = true;
        relativenumber = true;
        mouse = "a";
        shiftwidth = 2;
        tabstop = 2;
        expandtab = true;
        showmode = false;
        wrap = false;
        sidescrolloff = 8;
        virtualedit = "onemore";
	    };
      additionalRuntimePaths = [
        ./../nvim
      ];
      luaConfigRC.matugen-theme = "require('matugen').setup()";
      luaConfigRC.transparent-bg = ''
        local function make_transparent(group)
          vim.api.nvim_set_hl(0, group, { bg = 'NONE', ctermbg = 'NONE' })
        end
        make_transparent('Normal')
        make_transparent('NormalNC')
        make_transparent('SignColumn')
        make_transparent('LineNr')
        make_transparent('CursorLineNr')
        make_transparent('VertSplit')
        make_transparent('WinSeparator')
        make_transparent('StatusLine')
        make_transparent('StatusLineNC')
      '';
      luaConfigRC.diagnostic-hover = ''
    vim.api.nvim_create_autocmd("CursorHold", {
      buffer = bufnr,
      callback = function()
        local opts = {
          focusable = false,
          close_events = { "BufLeave", "CursorMoved", "InsertCharPre", "WinLeave" },
          border = 'rounded', 
          source = 'always',  
          prefix = ' ',
          scope = 'cursor',
        }
        vim.diagnostic.open_float(nil, opts)
      end,
    })
  '';
      theme.enable = false;
      extraPlugins = {
				base16-colorscheme = {
					package = pkgs.vimPlugins.base16-nvim;
				};
		  };
      statusline.lualine = {
        enable = true;
        integrations.breadcrumbs.nvim-navic.enable = true;
      };
      binds.whichKey.enable = true;
      telescope.enable = true;
      utility.oil-nvim = {
        enable = true;
        setupOpts = {
          default_file_explorer = true;
          columns = ["icon"];
        };
      };
      mini.files = {
        enable = true;
        setupOpts = {
          mappings = {
            close = "<Esc>";
            go_in = "<Right>";        # Стрелка вправо открывает папку (без закрытия меню)
            go_in_plus = "<CR>";      # Enter открывает файлы (и папки) и сразу закрывает проводник
            go_out = "<Left>";        # Стрелка влево возвращает на уровень вверх
            go_out_plus = "";         # Обнуляем лишнее, если нужно
          };
        };
      };
      mini.animate = {
        enable = true;
      };
      mini.icons = {
        enable = true;
      };
      mini.surround = {
        enable = true;
      };
      mini.ai = {
        enable = true;
      };
      tabline.nvimBufferline.enable = true;
      git.gitsigns.enable = true;
      ui.noice.enable = true;
    	autocomplete.blink-cmp.enable = true;
      languages = {
        enableTreesitter = true;
        enableFormat = true;
        enableExtraDiagnostics = true;

        nix = {
			    enable = true;
          format.type = [ "alejandra" ];
			    lsp = {
            enable = true;
            servers = ["nixd"];
         };
		    };
        qml = {
          enable = true;
          lsp.enable = true;
        };
        markdown = {
          enable = true;
          lsp.enable = true;
          extensions.render-markdown-nvim.enable = true;
        };
      };
        lsp.servers.nixd = {
    settings = {
      nixd = {
        nixpkgs = {
          expr = ''import (builtins.getFlake "/home/fil/.nix-dots").inputs.nixpkgs { }'';
        };
        options = {
          nixos = {
            expr = ''(builtins.getFlake "/home/fil/.nix-dots").nixosConfigurations.nil.options'';
          };
          home_manager = {
            expr = ''(builtins.getFlake "/home/fil/.nix-dots").nixosConfigurations.nil.options.home-manager.users.type.getSubOptions []'';
          };
        };
      };
    };
  };
      formatter.conform-nvim = {
        presets = {
          alejandra.enable = true;
          rustfmt.enable = true;
        };
      };
      keymaps = [
        { mode = "n"; key = "<C-Left>"; action = "<C-w>h"; desc = "Перейти в левое окно"; }
        { mode = "n"; key = "<C-Down>"; action = "<C-w>j"; desc = "Перейти в нижнее окно"; }
        { mode = "n"; key = "<C-Up>"; action = "<C-w>k"; desc = "Перейти в верхнее окно"; }
        { mode = "n"; key = "<C-Right>"; action = "<C-w>l"; desc = "Перейти в правое окно"; }
        { mode = "n"; key = "<leader>wv"; action = "<C-w>v"; }
        { mode = "n"; key = "<leader>ws"; action = "<C-w>s"; }
        { mode = "n"; key = "<leader>wc"; action = "<C-w>c"; }
        { mode = "n"; key = "<leader>e"; action = ":lua MiniFiles.open()<CR>"; desc = "Открыть/закрыть дерево файлов"; }
        { mode = "n"; key = "-"; action = ":lua require('oil').open()<CR>"; desc = "oil";}
        { mode = "n"; key = "<leader>ff"; action = ":Telescope find_files<CR>"; desc = "Поиск файлов по имени"; }
        { mode = "n"; key = "<leader>fg"; action = ":Telescope live_grep<CR>"; desc = "Поиск текста внутри файлов"; }
        { mode = "n"; key = "<S-Right>"; action = "<cmd>bnext<CR>"; desc = "Следующий файл (вкладка)"; }
        { mode = "n"; key = "<S-Left>";  action = "<cmd>bprev<CR>"; desc = "Предыдущий файл (вкладка)"; }
        { mode = "n"; key = "<leader>bd"; action = "<cmd>bdelete<CR>"; desc = "Закрыть текущий файл (сохранив окно)"; }
        { mode = "n"; key = "K"; action = ":lua vim.lsp.buf.hover()<CR>"; desc = "Показать документацию под курсором"; }
        { mode = "n"; key = "gd"; action = ":lua vim.lsp.buf.definition()<CR>"; desc = "Прыгнуть к определению функции/переменной"; }
        { mode = "n"; key = "[d"; action = ":lua vim.diagnostic.goto_prev()<CR>"; desc = "Предыдущая ошибка"; }
        { mode = "n"; key = "]d"; action = ":lua vim.diagnostic.goto_next()<CR>"; desc = "Следующая ошибка"; }
        { mode = "n"; key = "<leader>d"; action = "<cmd>lua vim.diagnostic.open_float(nil, {border = 'rounded'})<CR>"; desc = "открыть инфо об ошибке";}
      ];
    };
  };
}
