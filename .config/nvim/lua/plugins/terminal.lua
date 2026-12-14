return {
    -- {
    --     'vimpostor/vim-tpipeline',
    --     init = function()
    --         vim.cmd([[set fcs=stlnc:─,stl:─,vert:│]])
    --     end
    -- },
    {
        "mrjones2014/smart-splits.nvim",
        lazy = false,
        keys = function()
            local split = require('smart-splits')
            return {
                { '<A-h>', require('smart-splits').resize_left },
                { '<A-j>', require('smart-splits').resize_down },
                { '<A-k>', require('smart-splits').resize_up },
                { '<A-l>', require('smart-splits').resize_right },
                { '<C-k>', require('smart-splits').move_cursor_up },
                { '<C-j>', require('smart-splits').move_cursor_down },
                { '<C-h>', require('smart-splits').move_cursor_left },
                { '<C-l>', require('smart-splits').move_cursor_right },
            }
        end,
        opts = {
            -- Ignored buffer types (only while resizing)
            ignored_buftypes = {
                'nofile',
                -- 'quickfix',
                'prompt',
            },
            -- Ignored filetypes (only while resizing)
            ignored_filetypes = { 'NvimTree' },
            -- the default number of lines/columns to resize by at a time
            -- Desired behavior when your cursor is at an edge and you
            -- are moving towards that same edge:
            -- 'wrap' => Wrap to opposite side
            -- 'split' => Create a new split in the desired direction
            -- 'stop' => Do nothing
            -- function => You handle the behavior yourself
            -- NOTE: If using a function, the function will be called with
            -- a context object with the following fields:
            -- {
            --    mux = {
            --      type:'tmux'|'wezterm'|'kitty'
            --      current_pane_id():number,
            --      is_in_session(): boolean
            --      current_pane_is_zoomed():boolean,
            --      -- following methods return a boolean to indicate success or failure
            --      current_pane_at_edge(direction:'left'|'right'|'up'|'down'):boolean
            --      next_pane(direction:'left'|'right'|'up'|'down'):boolean
            --      resize_pane(direction:'left'|'right'|'up'|'down'):boolean
            --      split_pane(direction:'left'|'right'|'up'|'down',size:number|nil):boolean
            --    },
            --    direction = 'left'|'right'|'up'|'down',
            --    split(), -- utility function to split current Neovim pane in the current direction
            --    wrap(), -- utility function to wrap to opposite Neovim pane
            -- }
            -- NOTE: `at_edge = 'wrap'` is not supported on Kitty terminal
            -- multiplexer, as there is no way to determine layout via the CLI
            -- Desired behavior when the current window is floating:
            -- 'previous' => Focus previous Vim window and perform action
            -- 'mux' => Always forward action to multiplexer
            move = {
                same_row = false,
                at_edge = 'stop',
                float = 'previous',
            },
            -- when moving cursor between splits left or right,
            -- place the cursor on the same row of the *screen*
            -- regardless of line numbers. False by default.
            -- Can be overridden via function parameter, see Usage.

            -- whether the cursor should follow the buffer when swapping
            -- buffers by default; it can also be controlled by passing
            -- `{ move_cursor = true }` or `{ move_cursor = false }`
            -- when calling the Lua function.
            swap = {
                move_cursor = false
            },

            -- ignore these autocmd events (via :h eventignore) while processing
            -- smart-splits.nvim computations, which involve visiting different
            -- buffers and windows. These events will be ignored during processing,
            -- and un-ignored on completed. This only applies to resize events,
            -- not cursor movement events.
            resize = {
                amount = 1,
                ignored_events = {
                    'BufEnter',
                    'WinEnter',
                },
            },

            -- enable or disable a multiplexer integration;
            -- automatically determined, unless explicitly disabled or set,
            -- by checking the $TERM_PROGRAM environment variable,
            -- and the $KITTY_LISTEN_ON environment variable for Kitty
            mux = {
                backend = 'smart-splits-backend-tmux'
            },
            -- default logging level, one of: 'trace'|'debug'|'info'|'warn'|'error'|'fatal'
            log = {
                level = 'info',
            }

        },
        dependencies = {
            { 'smart-splits-nvim/backend-tmux', main = 'smart-splits-backend-tmux' },
        },
    },

    -- {
    --     'numToStr/Navigator.nvim',
    --     keys = {
    --         { '<C-S-h>', '<CMD>NavigatorLeft<CR>' },
    --         { '<C-S-l>', '<CMD>NavigatorRight<CR>' },
    --         { '<C-S-k>', '<CMD>NavigatorUp<CR>' },
    --         { '<C-S-j>', '<CMD>NavigatorDown<CR>' },
    --         { '<C-S-p>', '<CMD>NavigatorPrevious<CR>' },
    --     }
    -- },
}
