local amber = dofile(os.getenv("HOME") .. "/.local/share/rex/amber/amber.lua")

amber.setup({
	plugins = {
		{ "rawnly/smart-splits-backend-rex", main = "smart-splits-rex", opts = { resize_amount = 3 } },
		{ "irfn/rex-agents", opts = { panel_key = "cmd+l", waiting_key = "cmd+e" } },
	},
})

require("tmux") -- tmux-style key bindings, see tmux.lua
