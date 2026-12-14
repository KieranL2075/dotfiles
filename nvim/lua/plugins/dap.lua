return {
	{
		"rcarriga/nvim-dap-ui",
		dependencies = {
			"mfussenegger/nvim-dap",
			"nvim-neotest/nvim-nio",
			"mfussenegger/nvim-dap-python",
		},
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")

			dapui.setup()

			-- Configure C/C++ debugging via GDB
			dap.adapters.gdb = {
				type = "executable",
				command = "gdb",
				args = { "-i", "dap" },
			}

			dap.configurations.c = {
				{
					name = "Launch executable",
					type = "gdb",
					request = "launch",
					program = function()
						return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
					end,
					cwd = "${workspaceFolder}",
					stopAtEntry = false,
				},
			}
			dap.configurations.cpp = dap.configurations.c

			local function get_venv_python()
				local cwd = vim.fn.getcwd()
				for _, venv_name in ipairs({ ".venv", "venv" }) do
					local python_path = cwd .. "/" .. venv_name .. "/bin/python"
					if vim.fn.executable(python_path) == 1 then
						return python_path
					end
				end
				return "python3"
			end

			require("dap-python").setup("python3")
			dap.configurations.python = {
				{
					type = "python",
					request = "launch",
					name = "Run main.py (Project root)",
					program = "${workspaceFolder}/main.py",
					pythonPath = function()
						return get_venv_python()
					end,
					console = "integratedTerminal",
				},
				{
					type = "python",
					request = "launch",
					name = "Run Current File",
					program = "${file}",
					pythonPath = function()
						return get_venv_python()
					end,
					console = "integratedTerminal",
				},
			}

			dap.adapters.java = function(callback)
				local clients = vim.lsp.get_clients({ bufnr = 0, name = "jdtls" })
				local client = clients[1]
				if not client then
					vim.notify("No jdtls client attached to current buffer", vim.log.levels.ERROR)
					return
				end

				client:request("workspace/executeCommand", {
					command = "vscode.java.startDebugSession",
				}, function(err, port)
					if err then
						vim.notify("startDebugSession failed: " .. vim.inspect(err), vim.log.levels.ERROR)
						return
					end
					callback({
						type = "server",
						host = "127.0.0.1",
						port = tonumber(port),
					})
				end, vim.api.nvim_get_current_buf())
			end

			dap.configurations.java = {
				{
					type = "java",
					request = "attach",
					name = "Attach to Gradle Debug (5005)",
					hostName = "127.0.0.1",
					port = 5005,
				},
			}
			-- Automatically open/close the DAP UI when debugging starts/stops
			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated["dapui_config"] = function()
				dapui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end

			-- Keymaps for debugging
			vim.keymap.set("n", "<leader>b", dap.toggle_breakpoint, { desc = "Toggle Breakpoint" })
			vim.keymap.set("n", "<F10>", dap.continue, { desc = "Start/Continue Debugging" })
			vim.keymap.set("n", "<F11>", dap.step_into, { desc = "Step Into" })
			vim.keymap.set("n", "<F12>", dap.step_over, { desc = "Step Over" })
			vim.keymap.set("i", "<F10>", dap.continue, { desc = "Start/Continue Debugging" })
			vim.keymap.set("i", "<F11>", dap.step_into, { desc = "Step Into" })
			vim.keymap.set("i", "<F12>", dap.step_over, { desc = "Step Over" })
			vim.keymap.set("t", "<F10>", dap.continue, { desc = "Start/Continue Debugging" })
			vim.keymap.set("t", "<F11>", dap.step_into, { desc = "Step Into" })
			vim.keymap.set("t", "<F12>", dap.step_over, { desc = "Step Over" })
			vim.keymap.set("n", "<leader>d", dapui.toggle, { desc = "Toggle Debugger UI" })
			vim.keymap.set("n", "<C-S-k>", ":lua require('dap').down()<CR>")
			vim.keymap.set("n", "<C-S-j>", ":lua require('dap').up()<CR>")
			vim.keymap.set("t", "<C-S-k>", ":lua require('dap').down()<CR>")
			vim.keymap.set("t", "<C-S-j>", ":lua require('dap').up()<CR>")
			-- Colouring

			local sign = vim.fn.sign_define

			vim.api.nvim_set_hl(0, "DapBreakpoint", { bg = "#7C3A42" })
			vim.api.nvim_set_hl(0, "DapStopped", { bg = "#3570d5" })
			vim.api.nvim_set_hl(0, "DapBreakpointCondition", { bg = "#7C3A42" })
			vim.api.nvim_set_hl(0, "DapLogPoint", { bg = "#B9967D" })

			sign(
				"DapBreakpoint",
				{ text = "●", texthl = "DapBreakpoint", linehl = "DapBreakpoint", numhl = "DapBreakpoint" }
			)
			sign("DapBreakpointCondition", { text = "●", texthl = "DapBreakpointCondition", linehl = "", numhl = "" })
			sign("DapLogPoint", { text = "◆", texthl = "DapLogPoint", linehl = "", numhl = "" })
			sign("DapStopped", { text = "", texthl = "DapStopped", linehl = "DapStopped", numhl = "DapStopped" })
		end,
	},
}
