local binaries = require "config.binary_paths"

local function select_executable(file_filter)
    local co = coroutine.running()
    assert(co, "must be running in coroutine")

    local cwd = vim.fn.getcwd()

    local function finish(prompt_bufnr, value)
        require("telescope.actions").close(prompt_bufnr)
        coroutine.resume(co, value)
    end

    local picker = require("telescope.pickers").new({
        prompt_title = "Select executable",
        cwd = cwd,
    }, {
        finder = require("telescope.finders").new_oneshot_job({
            "fd",
            "--type",
            "x",
            "--hidden",
            "--exclude",
            ".git",
        }, {
            cwd = cwd,
            entry_maker = function(line)
                local path = line
                if path:sub(1, 1) ~= "/" then
                    path = vim.fs.normalize(vim.fs.joinpath(cwd, path))
                end
                return {
                    value = path,
                    display = line,
                    ordinal = line,
                    path = path,
                }
            end,
        }),
        sorter = require("telescope.sorters").get_generic_fuzzy_sorter(),
        previewer = false,
        attach_mappings = function(prompt_bufnr, map)
            local actions = require("telescope.actions")
            local action_state = require("telescope.actions.state")

            actions.select_default:replace(function()
                local selection = action_state.get_selected_entry()
                local path = selection and selection.value or nil
                if path and file_filter and not file_filter(path, vim.fn.getftype(path)) then
                    path = nil
                end
                finish(prompt_bufnr, path)
            end)

            local cancel = function()
                finish(prompt_bufnr, nil)
            end
            map("i", "<Esc>", cancel)
            map("n", "<Esc>", cancel)

            return true
        end,
    })
    picker:find()

    return coroutine.yield()
end

return {
    {
        "mfussenegger/nvim-dap",
        config = function()
            local dap = require("dap")

            dap.adapters.lldb = {
                type = "executable",
                command = binaries.lldb_dap,
                name = "lldb",
            }

            local check_executable = function(filepath, type)
                local stat_results = vim.system({ binaries.stat, "--format", "%A", filepath }):wait()
                if stat_results.code ~= 0 then
                    return false
                end
                return stat_results.stdout:sub(4, 4) == "x" and type == "file"
            end

            local args = {}
            vim.api.nvim_create_user_command("SetDebugLaunchArgs", function()
                vim.ui.input({ prompt = "Enter debuggee launch arguments: " }, function(inp)
                    args = {}
                    for arg in inp:gmatch("%S+") do
                        table.insert(args, arg)
                    end
                end)
            end, {})

            local cpp_config = {}
            setmetatable(cpp_config, {
                __call = function()
                    local executable = select_executable(check_executable)
                    if executable == nil then
                        return { program = dap.ABORT }
                    end

                    local settings = {
                        name = "LLDB launch file",
                        type = "lldb",
                        request = "launch",
                        program = executable,
                        cwd = "${workspaceFolder}",
                        args = args,
                        runInTerminal = true,
                        stopOnEntry = false,
                    }

                    return settings
                end,
            })

            dap.configurations.cpp = {
                cpp_config,
            }
            dap.configurations.c = {
                cpp_config,
            }
        end,
    },
    {
        "rcarriga/nvim-dap-ui",
        dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
        config = function()
            local dap = require("dap")
            local dapui = require("dapui")
            dapui.setup()

            local open_ui = function()
                dapui.open()
            end
            local close_ui = function()
                dapui.close()
            end

            dap.listeners.before["attach"]["dapui-config"] = open_ui
            dap.listeners.before["launch"]["dapui-config"] = open_ui
            dap.listeners.after["event_exited"]["dapui-config"] = close_ui
            dap.listeners.after["event_terminated"]["dapui-config"] = close_ui
        end,
    },
}
