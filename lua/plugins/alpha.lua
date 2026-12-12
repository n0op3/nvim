return {
    {
        "goolord/alpha-nvim",
        event = "VimEnter",
        enabled = true,
        init = false,
        opts = function()
            local dashboard = require("alpha.themes.dashboard")
            local logo = [[
                         ▀
█▄▀▀▄ ▄▀▀▀▄ ▄▀▀▀▄ █   █ ▀█  █▀▄▀▄
█   █ █▀▀▀▀ █   █ ▀▄ ▄▀  █  █ █ █
▀   ▀  ▀▀▀   ▀▀▀    ▀   ▀▀▀ ▀ ▀ ▀
    ]]

            dashboard.section.header.val = vim.split(logo, "\n")
            dashboard.section.buttons.val = {}
            return dashboard
        end,
        config = function(_, dashboard)
            -- close Lazy and re-open when the dashboard is ready
            if vim.o.filetype == "lazy" then
                vim.cmd.close()
                vim.api.nvim_create_autocmd("User", {
                    once = true,
                    pattern = "AlphaReady",
                    callback = function()
                        require("lazy").show()
                    end,
                })
            end

            require("alpha").setup(dashboard.opts)

            vim.api.nvim_create_autocmd("User", {
                once = true,
                pattern = "LazyVimStarted",
                callback = function()
                    local stats = require("lazy").stats()
                    local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
                    dashboard.section.footer.val = "「"
                        .. stats.loaded
                        .. "/"
                        .. stats.count
                        .. " plugins loaded in "
                        .. ms
                        .. "ms 」"
                    pcall(vim.cmd.AlphaRedraw)
                end,
            })
        end,
    },
}
