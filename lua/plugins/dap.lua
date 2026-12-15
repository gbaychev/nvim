local dap_common = {
    "mfussenegger/nvim-dap",
    config = function()
        vim.keymap.set('n', '<leader>db', '<cmd> DapToggleBreakpoint<CR>')
        vim.keymap.set('n', '<leader>dui', function()
            local widgets = require('dap.ui.widgets')
            local sidebar = widgets.sidebar(widgets.scopes)
            sidebar.open()
        end)
    end
}

local dap_go = {
    "leoluz/nvim-dap-go",
    ft = "go",
    dependencies = "mfussenegger/nvim-dap",
    config = function()
        require("dap-go").setup()
    end
}

local dap_ui = { "rcarriga/nvim-dap-ui", dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" } }

return {
    dap_common,
    dap_go,
    dap_ui
}
