return {
	manager = {
		prepend_keymap = {
			{
				on   = { "e" },
				run  = "shell '/usr/bin/nano $1' --block",
				desc = "Open file in nano",
			},
			{
				on   = { "<Enter>" },
				run  = "shell '/usr/bin/nano $1' --block",
				desc = "Open file in nano",
			},
		},
	},
}