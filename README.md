# Velo

A dark, animated UI library for Roblox.

```lua
local Velo = loadstring(game:HttpGet("https://raw.githubusercontent.com/smin0/VeloUi/main/Velo.lua"))()
```

See [`example.lua`](example.lua) for a full script.

## API

| Call | Notes |
|---|---|
| `Velo:CreateWindow(options)` | `Name`, `LoadingTitle`, `LoadingSubtitle`, `Theme`, `ToggleUIKeybind`, `SearchKeybind`, `Scale`, `Background`, `Profiles`, `ConfigurationSaving`, `KeySystem`, `KeySettings`, `Discord` |
| `Velo:Notify(options)` | `Title`, `Content`, `Duration`, `Actions = {{Name, Callback}}` |
| `Window:CreateTabGroup(name)` / `CreateTab(name, icon)` | `icon` is `"home"`, `"drop"`, `"sliders"`, `"search"`, `"target"`, `"run"`, `"list"`, `"brush"`, `"settings"`, `"save"`, `"code"`, `"document"`, or an asset id |
| `Tab:CreateSection(name)` | Following elements go into this section |
| `CreateButton`, `CreateToggle`, `CreateSlider`, `CreateInput` | Toggle: `Style = "Checkbox"` for a checkbox |
| `CreateDropdown`, `CreateKeybind`, `CreateColorPicker` | Dropdown: `MultipleOptions`; Keybind: `HoldToInteract` |
| `CreateLabel`, `CreateParagraph`, `CreateDivider` | |
| `element:Set(value)`, `element:SetVisible(bool)` | Dropdown also has `Refresh(options)` |
| `element:AddOptions()` | Returns a side panel; add toggles and sliders to it |
| `Window:LoadConfiguration()`, `SaveConfiguration()`, `ResetConfiguration()` | Call load after creating all elements |
| `Window:SetTheme(name)`, `SetVisibility(bool)`, `Minimize()`, `Destroy()` | |

Config files are written only where `writefile` exists. Elsewhere (for example Roblox Studio) settings last for the session.
In Studio, put `Velo.lua` in a ModuleScript and `require` it from a LocalScript.

## Window

- `Name` is the title in the top left.
- Running the script again closes the UI from the earlier run.
- `Shift` (either side) hides and shows the window. Change it with `ToggleUIKeybind` or `Window:SetToggleKey(key)`. Both take a key name or an `Enum.KeyCode`.
- `Ctrl` + `K` focuses the search box. Change the letter with `SearchKeybind`.
- The minimize button hides the window. The close button unloads the whole UI.
- The window is 800×600 and shrinks to fit small screens. `Scale` in `CreateWindow` sets the preferred size.

## Background

It's on by default: the bundled graphic image shows behind the window without setting anything. Pass `Background = false` to turn it off, or a table to configure it:

```lua
Background = {
	Transparency = 0.4, -- 0 is strongest, 1 is invisible
	Color = Color3.fromRGB(255, 255, 255), -- follows the theme's text color when omitted
	Image = 1234567890, -- optional Roblox asset id instead of the bundled image
}
```

Change it later with `Window:SetBackground(true, false or a table)` and `Window:SetBackgroundTransparency(value)`.

## Assets

Text uses the Inter font that Roblox hosts, and the notification bell is the [Lucide](https://lucide.dev) icon (ISC license).
Tab icons from `assets/icons/*.png` are embedded in `Velo.lua` as Base64 by the build script. They need `getcustomasset`; without it use `rbxassetid://` entries in `Velo.Icons`.
The files in `assets/fonts` are no longer loaded.

## Development

Edit the files in `src`, then rebuild `Velo.lua`:

```sh
python tools/build.py
```

`Velo.lua` is generated. Changes made to it directly are overwritten by the next build.

| Folder | Contents |
|---|---|
| `src/core` | Library table, theme painting, root GUI, connections |
| `src/config` | Theme colors |
| `src/util` | Instance creation, tweening, layout, storage |
| `src/assets` | Icon and font loading |
| `src/components` | Internal widgets such as button, popup, checkmark |
| `src/elements` | One file per `Create...` element |
| `src/overlays` | Notification, dialogs, loading screen, key system, Discord prompt |
| `src/window` | Window creation, tabs, search, appearance, configuration, input |

To add a file, load it with `import("folder/name")`. To add an element, also add its `import` line to `src/window/tabs.lua`.
