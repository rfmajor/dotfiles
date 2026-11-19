require("nvim-treesitter").install({
	-- A list of parser names, or "all" (the listed parsers MUST always be installed)
	"bash",
	"comment",
	"c",
	"css",
	"diff",
	"fish",
	"git_config",
	"git_rebase",
	"gitcommit",
	"gitignore",
	"html",
	"java",
	"javascript",
	"json",
	"latex",
	"lua",
	"luadoc",
	"make",
	"markdown",
	"markdown_inline",
	"norg",
	"python",
	"query",
	"regex",
	"scss",
	"svelte",
	"toml",
	"tsx",
	"typescript",
	"typst",
	"vim",
	"vimdoc",
	"vue",
	"xml",
})

vim.treesitter.language.register("html", "handlebars")
vim.treesitter.language.register("html", "hbs")

vim.filetype.add({
	extension = {
		hbs = "handlebars",
	},
})
