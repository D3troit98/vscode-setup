local wezterm = require 'wezterm'
local config = {}

-- https://wezfurlong.org/wezterm/config/lua/wezterm/target_triple.html
local is_windows = wezterm.target_triple == 'x86_64-pc-windows-msvc'

config.color_schemes = {
    ['Guweiz_Dark'] = {
        -- The default text color
        foreground = '#b0b0b0', -- Light gray for text
        -- The default background color
        background = '#1a1a1a', -- Very dark gray/almost black
        -- Overrides the cell background color when the current cell is occupied by the cursor
        cursor_bg = '#606060',
        cursor_fg = '#ffffff',
        cursor_border = '#606060',

        -- Ansi colors (0-7)
        ansi = {
            '#282828', -- Black
            '#cc241d', -- Red (muted)
            '#98971a', -- Green (muted)
            '#d79921', -- Yellow (muted)
            '#458588', -- Blue (muted)
            '#b16286', -- Magenta (muted)
            '#689d6a', -- Cyan (muted)
            '#a89984', -- White (light gray)
        },

        -- Bright ansi colors (8-15)
        brights = {
            '#928374', -- Bright Black (dark gray)
            '#fb4934', -- Bright Red
            '#b8bb26', -- Bright Green
            '#fabd2f', -- Bright Yellow
            '#83a598', -- Bright Blue
            '#d3869b', -- Bright Magenta
            '#8ec07c', -- Bright Cyan
            '#ebdbb2', -- Bright White (off-white)
        },

        -- Optional: adjust selection colors for better contrast
        selection_bg = '#3c3836',
        selection_fg = '#ebdbb2',

        -- Optional: tab bar colors
        tab_bar = {
            background = '#121212',
            active_tab = {
                bg_color = '#1a1a1a',
                fg_color = '#ffffff',
            },
            inactive_tab = {
                bg_color = '#0a0a0a',
                fg_color = '#808080',
            },
            inactive_tab_hover = {
                bg_color = '#2a2a2a',
                fg_color = '#ffffff',
            },
            new_tab = {
                bg_color = '#0a0a0a',
                fg_color = '#808080',
            },
            new_tab_hover = {
                bg_color = '#2a2a2a',
                fg_color = '#ffffff',
            },
        },
    },
}

-- Apply the custom theme
config.color_scheme = 'Guweiz_Dark'

config.adjust_window_size_when_changing_font_size = false
config.audible_bell = 'SystemBeep'

config.canonicalize_pasted_newlines = 'None'
config.command_palette_font_size = 16.0
config.command_palette_bg_color = '#1c1c1c'
config.cursor_blink_rate = 500
config.default_cursor_style = 'BlinkingBar'
config.font = wezterm.font('MonoLisa', { weight = 'Regular', italic = false })
config.font_rules = {
  {
    intensity = 'Bold',
    font = wezterm.font('MonoLisa', { italic = false, weight = 'Bold' }),
  },
}
config.font_size = is_windows and 14.0 or 20.0
-- Disable font ligatures
config.harfbuzz_features = { 'calt=1', 'clig=0', 'liga=0', 'zero', 'ss01' }
config.hide_tab_bar_if_only_one_tab = false
config.hyperlink_rules = wezterm.default_hyperlink_rules()
config.inactive_pane_hsb = {
  saturation = 1.0,
  brightness = 0.6,
}
config.leader = { key = '/', mods = 'CMD' }
config.max_fps = 120
config.mouse_bindings = {
  {
    event = { Up = { streak = 1, button = 'Left' } },
    mods = 'NONE',
    action = wezterm.action.CompleteSelection('PrimarySelection'),
  },

  {
    event = { Up = { streak = 1, button = 'Left' } },
    mods = 'CMD',
    action = wezterm.action.OpenLinkAtMouseCursor,
  },
}
config.quick_select_patterns = {
  '[0-9a-f]{7,40}', -- hashes
  '[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}', -- uuids
  'https?:\\/\\/\\S+',
}
config.quote_dropped_files = 'Posix'
config.scrollback_lines = 10000
config.send_composed_key_when_left_alt_is_pressed = false

config.show_new_tab_button_in_tab_bar = false
config.show_close_tab_button_in_tabs = false
config.switch_to_last_active_tab_when_closing_tab = true
config.tab_max_width = 80
config.underline_position = -4
config.use_fancy_tab_bar = true

config.window_decorations = 'RESIZE'
config.window_frame = {
  font = wezterm.font({ family = 'MonoLisa' }),
  font_size = is_windows and 12.0 or 18.0,
  active_titlebar_bg = '#1a1a1a',
  inactive_titlebar_bg = '#1a1a1a',
}

local process_icons = {
  ['docker'] = wezterm.nerdfonts.linux_docker,
  ['docker-compose'] = wezterm.nerdfonts.linux_docker,
  ['btm'] = '',
  ['psql'] = '󱤢',
  ['usql'] = '󱤢',
  ['kuberlr'] = wezterm.nerdfonts.linux_docker,
  ['ssh'] = wezterm.nerdfonts.fa_exchange,
  ['ssh-add'] = wezterm.nerdfonts.fa_exchange,
  ['kubectl'] = wezterm.nerdfonts.linux_docker,
  ['stern'] = wezterm.nerdfonts.linux_docker,
  ['nvim'] = wezterm.nerdfonts.custom_vim,
  ['make'] = wezterm.nerdfonts.seti_makefile,
  ['vim'] = wezterm.nerdfonts.dev_vim,
  ['node'] = wezterm.nerdfonts.dev_nodejs,
  ['go'] = wezterm.nerdfonts.seti_go,
  ['python3'] = '',
  ['zsh'] = wezterm.nerdfonts.dev_terminal,
  ['bash'] = wezterm.nerdfonts.cod_terminal_bash,
  ['htop'] = wezterm.nerdfonts.mdi_chart_donut_variant,
  ['cargo'] = wezterm.nerdfonts.dev_rust,
  ['sudo'] = wezterm.nerdfonts.fa_hashtag,
  ['lazydocker'] = wezterm.nerdfonts.linux_docker,
  ['git'] = wezterm.nerdfonts.dev_git,
  ['lua'] = wezterm.nerdfonts.seti_lua,
  ['wget'] = wezterm.nerdfonts.mdi_arrow_down_box,
  ['curl'] = wezterm.nerdfonts.mdi_flattr,
  ['gh'] = wezterm.nerdfonts.dev_github_badge,
  ['ruby'] = wezterm.nerdfonts.cod_ruby,
}

local function get_current_working_dir(tab)
  local current_dir = tab.active_pane and tab.active_pane.current_working_dir or { file_path = '' }
  local HOME_DIR = os.getenv('HOME')

  -- Get the file path
  local file_path = type(current_dir) == 'string' and current_dir or current_dir.file_path

  -- Decode file:// URLs
  if file_path:match('^file://') then
    file_path = file_path:gsub('file://[^/]*', '')
    if wezterm.url_decode then
      file_path = wezterm.url_decode(file_path)
    end
  end

  -- Remove any trailing slashes
  file_path = file_path:gsub('/+$', '')

  -- Return home symbol if we're in the home directory
  if file_path == HOME_DIR then
    return '~'
  end

  -- Return just the basename
  return file_path:match('([^/]+)$') or file_path
end

local function get_process(tab)
  if not tab.active_pane or tab.active_pane.foreground_process_name == '' then
    return nil
  end

  local process_name = string.gsub(tab.active_pane.foreground_process_name, '(.*[/\\])(.*)', '%2')
  if string.find(process_name, 'kubectl') then
    process_name = 'kubectl'
  end

  return process_icons[process_name] or string.format('[%s]', process_name)
end

wezterm.on('format-tab-title', function(tab, tabs, panes, config, hover, max_width)
    local has_unseen_output = false
    if not tab.is_active then
      for _, pane in ipairs(tab.panes) do
        if pane.has_unseen_output then
          has_unseen_output = true
          break
        end
      end
    end

    local cwd = get_current_working_dir(tab)
    local process = get_process(tab)

    local title
    if process then
      title = cwd ~= '' and string.format(' %s (%s) ', process, cwd) or string.format(' %s ', process)
    else
      title = cwd ~= '' and string.format(' (%s) ', cwd) or ' [?] '
    end

    if has_unseen_output then
      return {
        { Foreground = { Color = '#28719c' } },
        { Text = title },
      }
    end

    if tab.is_active then
      return {
        { Foreground = { Color = '#289c30' } },
        { Text = title },
      }
    else
      return {
        { Foreground = { Color = '#A9A9A9' } },
        { Text = title },
      }
    end
  end)

return config
