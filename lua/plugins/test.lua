-- PLUGIN: Launch tests from their file
return {
  "nvim-neotest/neotest",
  dependencies = {
    "nvim-neotest/nvim-nio",
    "nvim-lua/plenary.nvim",
    "antoinemadec/FixCursorHold.nvim",
    "nvim-treesitter/nvim-treesitter",
    "nvim-neotest/neotest-jest",
    "olimorris/neotest-rspec",
  },
  opts = function()
    return {
      discovery = {
        enabled = false,
        concurrent = 1,
      },
      running = {
        concurrent = true,
      },
      adapters = {
        require("neotest-jest")({
          jestCommand = "yarn test",
        }),
        require("neotest-rspec")({
          root_files = { "Gemfile" },
          engine_support = false,
          rspec_cmd = function()
            return "bin/rspec"
          end,
        }),
        -- require("neotest-playwright"),
      },
    }
  end,
}
