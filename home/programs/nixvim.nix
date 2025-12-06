{ config, pkgs, lib, ... }:
let
  OPENAI_API_KEY = "Secrets/Proton Implementation";
  VENICE_API_KEY = "Secrets/proton implemetation";
in {
  programs.nixvim = {
    enable = true;
    diagnostic.settings = {
      signs = true;
      underline = true;
      update_in_insert = true;
      virtual_text = true;
    };
    colorschemes.tokyonight = {
      enable = true;
      settings.style = "night";
    };
    defaultEditor = true;
    globals = {
      mapleader = " ";
      maplocalleader = " ";
    };
    keymaps = 
      let 
        normal = lib.mapAttrsToList ( key: action: { mode = "n"; inherit action key; }) { 
          "<Space>" = "<NOP>";
          "<leader>cc" = ":CodeCompanionChat";
          "<leader>nt" = ":NvimTreeToggle";
        };
        visual = lib.mapAttrsToList ( key: action: { mode = "v"; inherit action key; }) { 
        };
      in config.lib.nixvim.keymaps.mkKeymaps { options.silent = true; } (normal ++ visual);
      
    opts = {
      completeopt = [ "menu" "menuone" "noselect" ];
      number = true;
      relativenumber = true;
      shiftwidth = 2;
    };

    plugins = {
      blink-cmp.enable = true;
      
      codecompanion = {
        enable = true;
        settings = {
          adapters = {
            openai.__raw = ''
              function()
                return require("codecompanion.adapters").extend("openai", {
                  env = { api_key =  "${OPENAI_API_KEY}" },
                  schema = { model = { default = "o4-mini" } }
                })
              end
            '';
            venice.__raw = ''
              function()
                return require("codecompanion.adapters").extend("openai_compatible", {
                  name = "venice",
                  formatted_name = "Venice",
                  env = { 
                    api_key  = "${VENICE_API_KEY}",
                    url      = "https://api.venice.ai/api",
                    chat_url = "/v1/chat/completions",
                  },
                  schema = { model = { default = "llama-3.1-405b" } }
                })
              end
            '';
          };
          strategies = {
            chat.adapter = "venice";
            inline.adapter = "venice";
            agent.adapter = "venice";
          };
          opts = {
            log_level = "INFO";
            send_code = true;
            use_default_actions = true;
            use_default_prompts = true;
          };
          display = {
            chat.window.layout = "vertical";
            chat.window.position = "right";
            chat.window.opts.breakindent = true;
            chat.window.opts.number = false;
            chat.window.opts.relativenumber = false;
            action_palette.provider = "default";
            action_palette.opts.show_default_prompt_library = true;
          };
        };
      };

      cmp = {
        enable = true;
        settings = {
          snippet.expand = "function(args) require('luasnip').lsp_expand(args.body) end";
          mapping = {
            "<C-d>" = "cmp.mapping.scroll_docs(-4)";
            "<C-f>" = "cmp.mapping.scroll_docs(4)";
            "<C-Space>" = "cmp.mapping.complete()";
            "<C-e>" = "cmp.mapping.close()";
            "<Tab>" = "cmp.mapping(cmp.mapping.select_next_item(), {'i', 's'})";
            "<S-Tab>" = "cmp.mapping(cmp.mapping.select_prev_item(), {'i', 's'})";
            "<CR>" = "cmp.mapping.confirm({ select = true })";
          };
          sources = [
            { name = "path"; }
            { name = "nvim_lsp"; }
            { name = "luasnip"; }
            { name = "buffer"; option.get_bufnrs.__raw = "vim.api.nvim_list_bufs;"; }
            { name = "neorg"; }
            { name = "nixpkgs_maintainers"; }
          ];
        };
      };

      fugitive.enable = true;
      harpoon.enable = true;
      lualine.enable = true;
      luasnip.enable = true;
      
      lsp = {
        enable = true;
        inlayHints = true;
        keymaps = {
          silent = true;
          diagnostic = {
            "<leader>k" = "goto_prev";
            "<leader>j" = "goto_next";
          };
          lspBuf = {
            gd = "definition";
            gD = "references";
            gt = "type_definition";
            gi = "implementation";
            K = "hover";
            "<F2>" = "rename";
          };
        };
        servers = {
          clangd.enable = true;
          nixd.enable = true;
          texlab.enable = true;
          lua_ls = {
            enable = true;
            settings.diagnostics.globals = [ "vim" ];
          };
          pylyzer.enable = true;
          sqls.enable = true;
        };	  
      };
      
      lspkind = {
        enable = true;
        cmp = {
          menu = {
            nvim_lsp = "[LSP]";
            nvim_lua = "[api]";
            path = "[path]";
            luasnip = "[snip]";
            buffer = "[buffer]";
            neorg = "[neorg]";
            nixpkgs_maintainers = "[nxpkgs]";
          };
        };
      };
      lsp-format = {
        enable = true;
        lspServersToEnable = "all";
      };

      neo-tree.enable = true;
      nvim-tree.enable = true;
      oil.enable = true;
      telescope.enable = true;
      todo-comments.enable = true;
      treesitter.enable = true;
      web-devicons.enable = true;
      which-key.enable = true;
    };

    viAlias = true;
    vimAlias = true;

    extraConfigLua = ''
      require("tokyonight").setup({
        transparent = true,
        styles = {
          sidebars = "transparent",
          floats = "transparent",
        },
      })
      vim.cmd.colorscheme "tokyonight"

      -- Manually set NeoTree highlights for transparency
      vim.api.nvim_set_hl(0, "NeoTreeNormal", { bg = "none" })
      vim.api.nvim_set_hl(0, "NeoTreeNormalNC", { bg = "none" })
      vim.api.nvim_set_hl(0, "NeoTreeFloatNormal", { bg = "none" })
    '';
  };
}
