function Cscheme(cscheme)
	cscheme = cscheme or os.getenv("NEOVIM_COLORSCHEME") or "catppuccin"
	vim.cmd.colorscheme(cscheme)
end

Cscheme()
