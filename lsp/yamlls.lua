return {
	settings = {
		yaml = {
			schemaStore = {
				-- You must disable built-in schemaStore support if you want to use
				-- this plugin and its advanced options like `ignore`.
				enable = false,
				-- Avoid TypeError: Cannot read properties of undefined (reading 'length')
				url = "",
			},
			schemas = require('schemastore').yaml.schemas({
				extra = {
					{
						name = 'lima.yaml',
						description = 'Lima VM config (limactl generate-jsonschema)',
						url = 'file://' .. vim.fn.expand('~/.config/nvim/schemas/lima.json'),
						fileMatch = {
							'*.lima.yaml',
						},
					},
					{
						name = 'patroni.yml',
						description = 'Patroni config (hand-written)',
						url = 'file://' .. vim.fn.expand('~/.config/nvim/schemas/patroni.json'),
						fileMatch = {
							'**/postgres/compose/configs/patroni.yml',
						},
					},
				},
			}),
		},
	},
}
