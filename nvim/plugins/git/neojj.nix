{
  config,
  lib,
  pkgs,
  ...
}:
let
  neojj = pkgs.vimUtils.buildVimPlugin {
    pname = "neojj";
    version = "1.10.0-pr69";
    src = pkgs.fetchFromGitHub {
      owner = "atimofeev";
      repo = "neojj";
      # https://github.com/NicholasZolton/neojj/pull/69
      rev = "4e424035e964a155608ab914ef62b5f0e02f2e1f";
      hash = "sha256-IEpl4cNrpzbZH0WVUdzatESZ4XhTAtMQ1HCPsdzdUqw=";
    };
    dependencies = with pkgs.vimPlugins; [ plenary-nvim ];
    nvimSkipModules = [ "neojj.integrations.diffview" ];
  };
in
{

  extraPackages = with pkgs; [ jujutsu ];

  extraPlugins = [ { plugin = neojj; } ];

  extraConfigLua = # lua
    ''
      require("neojj").setup {
        disable_hint = true,
        disable_signs = true,
        graph_style = "ascii",
        show_project_header = false,
        status = {
          recent_commit_count = 30,
        },
        sections = {
          recent = { folded = false },
          bookmarks = { folded = true }
        },
        integrations = {
          codediff = ${lib.boolToString config.plugins.codediff.enable},
          diffview = ${lib.boolToString config.plugins.diffview.enable},
          fzf_lua = ${lib.boolToString config.plugins.fzf-lua.enable},
          mini_pick = ${lib.boolToString config.plugins.mini-pick.enable},
          snacks = ${lib.boolToString config.plugins.snacks.enable},
          telescope = ${lib.boolToString config.plugins.telescope.enable},
        },
      }

      map("n", "<leader>j", "<Cmd>Neojj<CR>", { desc = "Open Neojj" })
    '';

}
