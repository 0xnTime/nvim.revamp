require('vim._core.ui2').enable({

  enable = true, -- Whether to enable or disable the UI.

  msg = { -- Options related to the message module.

    ---@type string|table<string, 'cmd'|'msg'|'pager'> Default message target

    ---or table mapping |ui-messages| kinds, triggers and IDs to a target.

    ---Table keys are matched as a Lua pattern to the message ID. 'default'

    ---mapping applies to any omitted kind: { default = 'cmd', progress = 'msg' }.

    targets = 'cmd',

    dialog = { -- Options related to dialog window.

      height = 0.5, -- Maximum height.

    },

    msg = { -- Options related to msg window.

      height = 0.5, -- Maximum height.

    },

    pager = { -- Options related to message window.

      height = 0.999, -- Maximum height.

    },

  },

})
vim.loader.enable()

vim.g.mapleader = " "
require("config.options")
require("config.keymaps")
require("config.statusline")

-- Noctalia/matugen colors are applied in plugin/themes.lua (after base16-nvim loads).
-- Keep this marker so the Noctalia hook doesn't re-append its snippet: pcall(require, 'matugen')
