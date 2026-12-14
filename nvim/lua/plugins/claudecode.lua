return {
	"coder/claudecode.nvim",
	cmd = {
		"ClaudeCode",
		"ClaudeCodeFocus",
		"ClaudeCodeSend",
		"ClaudeCodeDiffAccept",
		"ClaudeCodeDiffDeny",
	},
	opts = {
		terminal_cmd = "env CLAUDE_CODE_MAX_CONTEXT_TOKENS=32768 ollama launch claude --model qwen3.5:9b",
		terminal = {
			provider = "native",
			split_side = "right",
			split_width_percentage = 0.35,
		},
	},
	keys = {
		{ "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude Code" },
		{
			"<leader>as",
			"<cmd>ClaudeCodeSend<cr>",
			mode = "v",
			desc = "Send selection to Claude",
		},
		{ "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept Claude diff" },
		{ "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny Claude diff" },
	},
}
