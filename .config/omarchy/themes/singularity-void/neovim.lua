-- Singularity Void theme for Neovim (derived from Singularity Forest / Aetheria)
-- Inspired by Audio Waveform Omarchy colorscheme and Base16-Tarot color palette

return {
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = function()
                -- Dark color palette
                local colors = {
                    -- Base colors (dark theme)
                    hex_0D1118 = '#0D1118', -- Very dark blue-purple
                    hex_0A0E15 = '#0A0E15', -- Very dark teal-blue
                    hex_152238 = '#152238', -- Dark desaturated blue
                    hex_1C2A40 = '#1C2A40', -- Dark muted blue-green
                    hex_22406A = '#22406A', -- Dark teal-blue
                    hex_2A4E74 = '#2A4E74', -- Dark desaturated blue-green

                    -- Foreground colors
                    hex_C5CDD8 = '#C5CDD8', -- Ice-blue foreground
                    hex_9ECE6A = '#9ECE6A', -- Green
                    hex_7E9F5C = '#7E9F5C', -- Muted green

                    -- Accent colors (singularity neon palette)
                    hex_A78BFA = '#A78BFA', -- Dark purple
                    hex_EF4A6B = '#EF4A6B', -- Bright red
                    hex_A78BFA = '#A78BFA', -- Violet
                    hex_8FBCF5 = '#8FBCF5', -- Bright cyan-blue
                    hex_F93D3B = '#F93D3B', -- Vibrant red
                    hex_F2D08F = '#F2D08F', -- Light orange-yellow
                    hex_C4B5FD = '#C4B5FD', -- Vibrant pink-red
                    hex_6FD6E0 = '#6FD6E0', -- Light blue-green
                    hex_5684AE = '#5684AE', -- Dark green
                }
                ---@diagnostic disable: undefined-global
                -- Reset highlighting
                vim.cmd('highlight clear')
                if vim.fn.exists('syntax_on') then
                    vim.cmd('syntax reset')
                end

                vim.o.termguicolors = true
                vim.o.background = 'dark'
                vim.g.colors_name = 'singularity-void'

                local hl = vim.api.nvim_set_hl

                -- Editor highlights
                hl(0, 'Normal', { fg = colors.hex_C5CDD8, bg = colors.hex_0D1118 })
                hl(0, 'NormalFloat', { fg = colors.hex_C5CDD8, bg = colors.hex_0A0E15 })
                hl(0, 'FloatBorder', { fg = colors.hex_A78BFA, bg = colors.hex_0A0E15 })
                hl(0, 'FloatTitle', { fg = colors.hex_8FBCF5, bg = colors.hex_0A0E15, bold = true })
                hl(0, 'Cursor', { fg = colors.hex_0D1118, bg = colors.hex_A78BFA })
                hl(0, 'CursorLine', { bg = colors.hex_0A0E15 })
                hl(0, 'CursorLineNr', { fg = colors.hex_8FBCF5, bold = true })
                hl(0, 'LineNr', { fg = colors.hex_7E9F5C })
                hl(0, 'Visual', { bg = colors.hex_152238 })
                hl(0, 'VisualNOS', { bg = colors.hex_152238 })
                hl(0, 'Search', { fg = colors.hex_0D1118, bg = colors.hex_8FBCF5 })
                hl(0, 'IncSearch', { fg = colors.hex_0D1118, bg = colors.hex_A78BFA })
                hl(0, 'MatchParen', { fg = colors.hex_C4B5FD, bold = true })

                -- Syntax highlighting
                hl(0, 'Comment', { fg = colors.hex_2A4E74, italic = true })
                hl(0, 'Constant', { fg = colors.hex_F2D08F })
                hl(0, 'String', { fg = colors.hex_A78BFA })
                hl(0, 'Character', { fg = colors.hex_A78BFA })
                hl(0, 'Number', { fg = colors.hex_F2D08F })
                hl(0, 'Boolean', { fg = colors.hex_F2D08F })
                hl(0, 'Float', { fg = colors.hex_F2D08F })
                hl(0, 'Identifier', { fg = colors.hex_C5CDD8 })
                hl(0, 'Function', { fg = colors.hex_6FD6E0 })
                hl(0, 'Statement', { fg = colors.hex_A78BFA })
                hl(0, 'Conditional', { fg = colors.hex_A78BFA })
                hl(0, 'Repeat', { fg = colors.hex_A78BFA })
                hl(0, 'Label', { fg = colors.hex_EF4A6B })
                hl(0, 'Operator', { fg = colors.hex_C5CDD8 })
                hl(0, 'Keyword', { fg = colors.hex_A78BFA })
                hl(0, 'Exception', { fg = colors.hex_F93D3B })
                hl(0, 'PreProc', { fg = colors.hex_C4B5FD })
                hl(0, 'Include', { fg = colors.hex_C4B5FD })
                hl(0, 'Define', { fg = colors.hex_C4B5FD })
                hl(0, 'Macro', { fg = colors.hex_C4B5FD })
                hl(0, 'PreCondit', { fg = colors.hex_C4B5FD })
                hl(0, 'Type', { fg = colors.hex_EF4A6B })
                hl(0, 'StorageClass', { fg = colors.hex_EF4A6B })
                hl(0, 'Structure', { fg = colors.hex_EF4A6B })
                hl(0, 'Typedef', { fg = colors.hex_EF4A6B })
                hl(0, 'Special', { fg = colors.hex_8FBCF5 })
                hl(0, 'SpecialChar', { fg = colors.hex_8FBCF5 })
                hl(0, 'Tag', { fg = colors.hex_A78BFA })
                hl(0, 'Delimiter', { fg = colors.hex_C5CDD8 })
                hl(0, 'SpecialComment', { fg = colors.hex_2A4E74, italic = true, bold = true })
                hl(0, 'Debug', { fg = colors.hex_F93D3B })
                hl(0, 'Underlined', { underline = true })
                hl(0, 'Error', { fg = colors.hex_F93D3B, bold = true })
                hl(0, 'Todo', { fg = colors.hex_8FBCF5, bold = true })

                -- UI elements
                hl(0, 'StatusLine', { fg = colors.hex_C5CDD8, bg = colors.hex_152238 })
                hl(0, 'StatusLineNC', { fg = colors.hex_7E9F5C, bg = colors.hex_0A0E15 })
                hl(0, 'TabLine', { fg = colors.hex_7E9F5C, bg = colors.hex_152238 })
                hl(0, 'TabLineFill', { bg = colors.hex_0A0E15 })
                hl(0, 'TabLineSel', { fg = colors.hex_A78BFA, bg = colors.hex_0D1118, bold = true })
                hl(0, 'Pmenu', { fg = colors.hex_C5CDD8, bg = colors.hex_0A0E15 })
                hl(0, 'PmenuSel', { fg = colors.hex_8FBCF5, bg = colors.hex_1C2A40, bold = true })
                hl(0, 'PmenuSbar', { bg = colors.hex_152238 })
                hl(0, 'PmenuThumb', { bg = colors.hex_EF4A6B })
                hl(0, 'WildMenu', { fg = colors.hex_0D1118, bg = colors.hex_A78BFA })
                hl(0, 'VertSplit', { fg = colors.hex_1C2A40 })
                hl(0, 'WinSeparator', { fg = colors.hex_1C2A40 })
                hl(0, 'Folded', { fg = colors.hex_7E9F5C, bg = colors.hex_0A0E15 })
                hl(0, 'FoldColumn', { fg = colors.hex_C4B5FD, bg = colors.hex_0D1118 })
                hl(0, 'SignColumn', { fg = colors.hex_EF4A6B, bg = colors.hex_0D1118 })
                hl(0, 'ColorColumn', { bg = colors.hex_0A0E15 })

                -- Diff highlighting
                hl(0, 'DiffAdd', { fg = colors.hex_9ECE6A, bg = colors.hex_0A0E15 })
                hl(0, 'DiffChange', { fg = colors.hex_8FBCF5, bg = colors.hex_0A0E15 })
                hl(0, 'DiffDelete', { fg = colors.hex_F93D3B, bg = colors.hex_0A0E15 })
                hl(0, 'DiffText', { fg = colors.hex_C5CDD8, bg = colors.hex_1C2A40, bold = true })

                -- Git signs
                hl(0, 'GitSignsAdd', { fg = colors.hex_9ECE6A })
                hl(0, 'GitSignsChange', { fg = colors.hex_8FBCF5 })
                hl(0, 'GitSignsDelete', { fg = colors.hex_F93D3B })

                -- Diagnostic highlights
                hl(0, 'DiagnosticError', { fg = colors.hex_F93D3B })
                hl(0, 'DiagnosticWarn', { fg = colors.hex_8FBCF5 })
                hl(0, 'DiagnosticInfo', { fg = colors.hex_F2D08F })
                hl(0, 'DiagnosticHint', { fg = colors.hex_C4B5FD })
                hl(0, 'DiagnosticUnderlineError', { undercurl = true, sp = colors.hex_F93D3B })
                hl(0, 'DiagnosticUnderlineWarn', { undercurl = true, sp = colors.hex_8FBCF5 })
                hl(0, 'DiagnosticUnderlineInfo', { undercurl = true, sp = colors.hex_F2D08F })
                hl(0, 'DiagnosticUnderlineHint', { undercurl = true, sp = colors.hex_C4B5FD })

                -- LSP highlights
                hl(0, 'LspReferenceText', { bg = colors.hex_152238 })
                hl(0, 'LspReferenceRead', { bg = colors.hex_152238 })
                hl(0, 'LspReferenceWrite', { bg = colors.hex_152238, underline = true })

                -- Treesitter highlights
                hl(0, '@variable', { fg = colors.hex_C5CDD8 })
                hl(0, '@variable.builtin', { fg = colors.hex_F2D08F })
                hl(0, '@variable.parameter', { fg = colors.hex_C5CDD8 })
                hl(0, '@variable.member', { fg = colors.hex_6FD6E0 })
                hl(0, '@constant', { fg = colors.hex_F2D08F })
                hl(0, '@constant.builtin', { fg = colors.hex_F2D08F })
                hl(0, '@constant.macro', { fg = colors.hex_8FBCF5 })
                hl(0, '@module', { fg = colors.hex_EF4A6B })
                hl(0, '@module.builtin', { fg = colors.hex_EF4A6B })
                hl(0, '@label', { fg = colors.hex_EF4A6B })
                hl(0, '@string', { fg = colors.hex_A78BFA })
                hl(0, '@string.escape', { fg = colors.hex_8FBCF5 })
                hl(0, '@string.special', { fg = colors.hex_8FBCF5 })
                hl(0, '@string.regexp', { fg = colors.hex_C4B5FD })
                hl(0, '@character', { fg = colors.hex_A78BFA })
                hl(0, '@character.special', { fg = colors.hex_8FBCF5 })
                hl(0, '@boolean', { fg = colors.hex_F2D08F })
                hl(0, '@number', { fg = colors.hex_F2D08F })
                hl(0, '@number.float', { fg = colors.hex_F2D08F })
                hl(0, '@type', { fg = colors.hex_EF4A6B })
                hl(0, '@type.builtin', { fg = colors.hex_EF4A6B })
                hl(0, '@type.definition', { fg = colors.hex_EF4A6B })
                hl(0, '@attribute', { fg = colors.hex_C4B5FD })
                hl(0, '@property', { fg = colors.hex_6FD6E0 })
                hl(0, '@function', { fg = colors.hex_6FD6E0 })
                hl(0, '@function.builtin', { fg = colors.hex_6FD6E0 })
                hl(0, '@function.call', { fg = colors.hex_6FD6E0 })
                hl(0, '@function.macro', { fg = colors.hex_C4B5FD })
                hl(0, '@function.method', { fg = colors.hex_6FD6E0 })
                hl(0, '@function.method.call', { fg = colors.hex_6FD6E0 })
                hl(0, '@constructor', { fg = colors.hex_EF4A6B })
                hl(0, '@operator', { fg = colors.hex_C5CDD8 })
                hl(0, '@keyword', { fg = colors.hex_A78BFA })
                hl(0, '@keyword.coroutine', { fg = colors.hex_A78BFA })
                hl(0, '@keyword.function', { fg = colors.hex_A78BFA })
                hl(0, '@keyword.operator', { fg = colors.hex_A78BFA })
                hl(0, '@keyword.import', { fg = colors.hex_C4B5FD })
                hl(0, '@keyword.conditional', { fg = colors.hex_A78BFA })
                hl(0, '@keyword.repeat', { fg = colors.hex_A78BFA })
                hl(0, '@keyword.return', { fg = colors.hex_A78BFA })
                hl(0, '@keyword.exception', { fg = colors.hex_F93D3B })
                hl(0, '@comment', { fg = colors.hex_2A4E74, italic = true })
                hl(0, '@comment.documentation', { fg = colors.hex_2A4E74, italic = true })
                hl(0, '@punctuation', { fg = colors.hex_C5CDD8 })
                hl(0, '@punctuation.bracket', { fg = colors.hex_C5CDD8 })
                hl(0, '@punctuation.delimiter', { fg = colors.hex_C5CDD8 })
                hl(0, '@punctuation.special', { fg = colors.hex_8FBCF5 })
                hl(0, '@tag', { fg = colors.hex_A78BFA })
                hl(0, '@tag.attribute', { fg = colors.hex_EF4A6B })
                hl(0, '@tag.delimiter', { fg = colors.hex_C5CDD8 })

                -- Telescope
                hl(0, 'TelescopeBorder', { fg = colors.hex_A78BFA })
                hl(0, 'TelescopePromptBorder', { fg = colors.hex_EF4A6B })
                hl(0, 'TelescopeResultsBorder', { fg = colors.hex_A78BFA })
                hl(0, 'TelescopePreviewBorder', { fg = colors.hex_F2D08F })
                hl(0, 'TelescopeSelection', { fg = colors.hex_8FBCF5, bg = colors.hex_152238, bold = true })
                hl(0, 'TelescopeMatching', { fg = colors.hex_A78BFA, bold = true })

                -- Neo-tree
                hl(0, 'NeoTreeNormal', { fg = colors.hex_C5CDD8, bg = colors.hex_0D1118 })
                hl(0, 'NeoTreeDirectoryName', { fg = colors.hex_EF4A6B })
                hl(0, 'NeoTreeDirectoryIcon', { fg = colors.hex_A78BFA })
                hl(0, 'NeoTreeFileName', { fg = colors.hex_C5CDD8 })
                hl(0, 'NeoTreeFileIcon', { fg = colors.hex_C5CDD8 })
                hl(0, 'NeoTreeIndentMarker', { fg = colors.hex_1C2A40 })
                hl(0, 'NeoTreeRootName', { fg = colors.hex_A78BFA, bold = true })
                hl(0, 'NeoTreeGitModified', { fg = colors.hex_8FBCF5 })
                hl(0, 'NeoTreeGitAdded', { fg = colors.hex_9ECE6A })
                hl(0, 'NeoTreeGitDeleted', { fg = colors.hex_F93D3B })

                -- Terminal colors (matching theme palette)
                vim.g.terminal_color_0 = '#161B24'
                vim.g.terminal_color_1 = '#EF4A6B'
                vim.g.terminal_color_2 = '#9ECE6A'
                vim.g.terminal_color_3 = '#E6C384'
                vim.g.terminal_color_4 = '#6FA3E0'
                vim.g.terminal_color_5 = '#A78BFA'
                vim.g.terminal_color_6 = '#5CC6BA'
                vim.g.terminal_color_7 = '#A3ADBA'
                vim.g.terminal_color_8 = '#636E80'
                vim.g.terminal_color_9 = '#FF6B85'
                vim.g.terminal_color_10 = '#B8E68A'
                vim.g.terminal_color_11 = '#F2D08F'
                vim.g.terminal_color_12 = '#8FBCF5'
                vim.g.terminal_color_13 = '#C4B5FD'
                vim.g.terminal_color_14 = '#80DCD0'
                vim.g.terminal_color_15 = '#E6EDF5'
            end,
        },
    },
}
