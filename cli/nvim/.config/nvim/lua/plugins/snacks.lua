local project_dirs = {
    vim.fn.expand("~/work"),
    vim.fn.expand("~/school"),
    vim.fn.expand("~/projects"),
}

local config_dir = vim.fn.resolve(vim.fn.stdpath("config"))

return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    config = function()
        require("snacks").setup({
            bigfile = { enabled = true },
            image = { enabled = false },
            indent = { enabled = true },
            lazygit = { enabled = false },
            picker = {
                enabled = true,
                exclude = {
                    ".git",
                    "node_modules",
                    "target",
                    "build",
                    "dist",
                    ".venv",
                    "venv",
                    "*.pyc",
                    "*.log",
                    -- Binary & Media
                    "*.png",
                    "*.jpg",
                    "*.jpeg",
                    "*.gif",
                    "*.webp",
                    "*.ico",
                    "*.pdf",
                    "*.zip",
                    "*.tar",
                    "*.gz",
                    "*.mp4",
                    "*.mkv",
                    "*.mp3",
                    "*.exe",
                    "*.dll",
                    "*.so",
                    "*.dylib",
                },
                win = {
                    list = {
                        keys = {
                            ["<C-x>"] = { "bufdelete", mode = { "n", "i" } },
                        },
                    },
                },
            },
            dashboard = {
                enabled = true,
                -- keys are the same leader maps as everywhere else, shown as [leader + ff]
                formats = {
                    key = function(item)
                        return { { "[", hl = "special" }, { (item.key:gsub("<leader>", "leader + ")), hl = "key" }, { "]", hl = "special" } }
                    end,
                },
                preset = {
                    header = [[
            █                                                █            
             █    █                                         █   █         
             ██    █                                  █    █   █          
          █  █      █                █       █   █   █     █  █           
           █ █    ██  █     █   █    █       █      █      ███            
           ████   █    █████  █████   █     █    █  ██     ████           
            ██ █  ██  ██     █     █  █     █   ██  ███   █ ██            
            ██  █ ██  █████  █     █  ██   ██    █  ██ █ █  ██            
            ██   ███  ██     █     █  ███ ███    █  ██ ███  ██            
            ██    ██  ██   █ ██   ██   █████    ██  ██  █   ███           
            ██     █  █████    ███      ███    ██  ████     ███           
           ███     █    █  █  █          █    █     █       ███           
          ██ ██     ██   █     █          █        █       ██  ██         
         █     █     █                     █      █       █     █         
        █       █     █                          █       █       █        
         █       █                                      █         █       
          █                                            █         █        
                ]],
                    keys = {
                        {
                            icon = " ",
                            key = "<leader>ff",
                            desc = "Find File",
                            action = function()
                                Snacks.picker.files()
                            end,
                        },
                        {
                            icon = " ",
                            key = "<leader>fr",
                            desc = "Recent Files",
                            action = function()
                                Snacks.picker.recent()
                            end,
                        },
                        {
                            icon = " ",
                            key = "<leader>fg",
                            desc = "Live Grep",
                            action = function()
                                Snacks.picker.grep()
                            end,
                        },
                        {
                            icon = " ",
                            key = "<leader>fc",
                            desc = "Find Config",
                            action = function()
                                Snacks.picker.files({ dirs = { config_dir } })
                            end,
                        },
                        {
                            icon = " ",
                            key = "<leader>fC",
                            desc = "Grep Config",
                            action = function()
                                Snacks.picker.grep({ dirs = { config_dir } })
                            end,
                        },
                    },
                },
                sections = {
                    { section = "header" },
                    { section = "keys", gap = 1, padding = 1 },
                    { section = "recent_files", icon = " ", title = "Recent Files", indent = 2, padding = 1 },
                },
            },
        })
        vim.keymap.set("n", "<leader>un", function()
            Snacks.notifier.hide()
        end, { desc = "Dismiss notifications" })
        vim.keymap.set({ "n", "t" }, "<A-h>", function()
            Snacks.terminal.toggle(
                nil,
                { win = { position = "float", width = 0.95, height = 0.65, border = "single" } }
            )
        end, { desc = "Toggle terminal" })
        vim.keymap.set("n", "<leader>ff", function()
            Snacks.picker.files()
        end, { desc = "Find Files" })
        vim.keymap.set("n", "<leader>fg", function()
            Snacks.picker.grep()
        end, { desc = "Live Grep" })
        vim.keymap.set("n", "<leader>fp", function()
            Snacks.picker.grep({ dirs = project_dirs })
        end, { desc = "Grep (all projects)" })
        vim.keymap.set("n", "<leader>fr", function()
            Snacks.picker.recent()
        end, { desc = "Recent Files" })
        vim.keymap.set({ "n", "x" }, "<leader>fw", function()
            Snacks.picker.grep_word()
        end, { desc = "Find Word" })
        vim.keymap.set("n", "<leader>fb", function()
            Snacks.picker.grep_buffers()
        end, { desc = "Grep Buffers" })
        vim.keymap.set("n", "<leader>fh", function()
            Snacks.picker.help()
        end, { desc = "Help Tags" })
        vim.keymap.set("n", "<leader>fk", function()
            Snacks.picker.keymaps({ confirm = "edit" })
        end, { desc = "Keymaps" })
        vim.keymap.set("n", "<leader>fd", function()
            Snacks.picker.diagnostics()
        end, { desc = "Diagnostics" })
        vim.keymap.set("n", "<leader>fc", function()
            Snacks.picker.files({ dirs = { config_dir } })
        end, { desc = "Neovim Config Files" })
        vim.keymap.set("n", "<leader>fC", function()
            Snacks.picker.grep({ dirs = { config_dir } })
        end, { desc = "Grep Neovim Config" })
        vim.keymap.set("n", "<leader>ft", function()
            Snacks.picker.grep({
                search = "TODO|NOTE",
                live = false,
                focus = "list",
            })
        end, { desc = "TODO list" })
        vim.keymap.set("n", "<C-x>", function()
            Snacks.bufdelete()
        end, { desc = "Delete Buffer" })
    end,
}
