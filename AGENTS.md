# VeloUi AI Maintainer Guide

This file is the working reference for AI agents changing VeloUi. Follow the public API and repository rules below, and check the source when this guide and the implementation disagree.

## Project facts

- VeloUi is a Roblox Luau UI library.
- The current version is defined by `Velo.Version` in `src/core/library.lua`.
- `Velo.lua` is the generated, single-file distribution. The modular source lives in `src/`.
- `example.lua` is the runnable widget example and prints `Velo.Version`.
- The public entry point is `Velo:CreateWindow(options)`.

## Basic use

```lua
local Velo = loadstring(game:HttpGet(
	"https://raw.githubusercontent.com/smin0/VeloUi/main/Velo.lua"
))()

print("Velo version: " .. tostring(Velo.Version))

local window = Velo:CreateWindow({
	Name = "My UI",
	Theme = "Dark",
	ToggleUIKeybind = "Shift",
	SearchKeybind = "K",
	Background = true,
})

window:CreateTabGroup("Main")
local tab = window:CreateTab("Controls", "sliders")
local section = tab:CreateSection("General", "Left")

local enabled = section:CreateToggle({
	Name = "Enabled",
	CurrentValue = false,
	Flag = "Enabled",
	Callback = function(value)
		print("Enabled:", value)
	end,
})
```

In Roblox Studio, put `Velo.lua` in a `ModuleScript` and call `require` from a `LocalScript`. The `loadstring` example requires an environment that permits it.

## Window API

### `Velo:CreateWindow(options)`

Supported options:

| Option | Meaning |
| --- | --- |
| `Name` | Window title. |
| `LoadingTitle`, `LoadingSubtitle` | Optional loading screen shown before the window. |
| `Theme` | Built-in theme name or a table of theme color keys to `Color3` values. |
| `ToggleUIKeybind` | Key name or `Enum.KeyCode`; defaults to `Shift`. |
| `SearchKeybind` | Letter used with Ctrl to focus search; defaults to `K`. |
| `Scale` | Preferred UI scale. The window also scales down to fit the viewport. |
| `Background` | `true`, `false`, or a settings table described below. The default is enabled. |
| `Profiles` | Incomplete legacy integration. Do not use for new work; build profile UI with elements. |
| `ConfigurationSaving` | Incomplete legacy integration. Do not use for new work; build config UI with elements and explicit callbacks. |
| `KeySystem`, `KeySettings` | Incomplete legacy integration. Do not use for new work; build key UI with elements and app-owned validation. |
| `Discord` | Incomplete legacy integration. Do not use for new work; build Discord UI with elements and app-owned callbacks. |

The window starts visible. Shift toggles visibility by default; Ctrl+K focuses search. `ToggleUIKeybind` and `SearchKeybind` accept key names or `Enum.KeyCode` values. The close button destroys the UI.

Background settings:

```lua
Background = {
	Enabled = true,
	Transparency = 0.4, -- 0 is opaque/strong; 1 is invisible
	Color = Color3.fromRGB(255, 255, 255), -- optional tint
	Image = 1234567890, -- optional Roblox asset id or image string
}
```

Use `Background = false` to disable it. The library uses its bundled graphic when `Image` is omitted. `Window:SetBackground(trueOrFalseOrSettings)` and `Window:SetBackgroundTransparency(number)` update it later.

### Tabs and sections

- `Window:CreateTabGroup(name)` adds a sidebar heading; it does not contain tabs itself.
- `Window:CreateTab(name, icon)` returns a tab. Built-in icon names include `home`, `drop`, `sliders`, `search`, `target`, `run`, `list`, `brush`, `settings`, `save`, `code`, and `document`. A Roblox asset id is also accepted.
- `Tab:CreateSection(name, side)` returns a section. `side` may be `"Left"` or `"Right"`; omitting it uses the normal alternating placement.
- Add controls to the returned section. Calling a `Create...` method on a tab with no current section creates a `General` section.
- `Window:SelectTab(tab)` selects a tab object returned by `CreateTab`.

## Element API

All element options may include `Flag` for configuration save/load. Flags must be unique within the UI. Most element constructors return an element object with `SetVisible(bool)` and `AddOptions()`.

| Constructor | Main options | Callback/value behavior |
| --- | --- | --- |
| `CreateButton` | `Name`, optional `Text`, optional `Arrow`, `Callback` | `Text` defaults to `"Run"`. `Arrow = true` uses a full-row arrow button. |
| `CreateToggle` | `Name`, `CurrentValue`, optional `Style`, `Callback` | Callback receives a boolean. `Style = "Checkbox"` renders a checkbox; otherwise it renders a switch. |
| `CreateSlider` | `Name`, `Range = { min, max }`, `CurrentValue`, optional `Increment`, optional `Suffix`, `Callback` | Values are clamped and quantized to `Increment` (default `1`). A zero value displays as `Auto`. |
| `CreateInput` | `Name`, `CurrentValue`, `PlaceholderText`, optional `RemoveTextAfterFocusLost`, `Callback` | Callback receives text when the input is committed. |
| `CreateDropdown` | `Name`, `Options`, `CurrentOption`, optional `MultipleOptions`, `Callback` | `CurrentOption` may be a string or array. Callback and `Set` use an array of selected strings, including single-select mode. |
| `CreateKeybind` | `Name`, optional `CurrentKeybind`, optional `HoldToInteract`, `Callback`, `OnChanged` | Default key is `F`. `OnChanged` receives the new key name. Normal callback receives the key name; hold mode receives `true` on press and `false` on release. |
| `CreateColorPicker` | `Name`, optional `Color`, `Callback` | Values and callbacks use `Color3`. |
| `CreateLabel` | A string value | The returned label supports `Set(string)`. |
| `CreateParagraph` | `Title`, `Content` | The returned paragraph supports `Set({ Title = ..., Content = ... })`; content wraps. |
| `CreateDivider` | None | Adds a separator between rows. Trailing divider rows are hidden. |

Examples:

```lua
local mode = section:CreateDropdown({
	Name = "Mode",
	Options = { "First", "Second" },
	CurrentOption = "First",
	Callback = function(selected)
		print(selected[1])
	end,
})

mode:Refresh({ "First", "Second", "Third" })
mode:Set("Third")

local slider = section:CreateSlider({
	Name = "Amount",
	Range = { 0, 100 },
	CurrentValue = 50,
	Increment = 1,
	Suffix = "%",
	Callback = function(value)
		print(value)
	end,
})
```

`element:Set(value)` is available on controls that implement a value setter. For a paragraph, pass the `{ Title, Content }` table. `CreateButton` does not expose a value setter. `Dropdown:Refresh(options)` replaces the choices and closes its open popup; it does not choose a new value automatically.

`element:AddOptions()` returns a nested settings container. Add normal elements to that container. The options are shown from the parent element's `...` button.

## Unfinished integrations: build with elements

The built-in config/profile, key-system, and Discord integrations are incomplete. AI agents must not use these window options or helper APIs for new features. Construct the UI with the normal section and element APIs, then implement the requested behavior in explicit application callbacks.

- **Config UI:** use buttons, dropdowns, inputs, and labels for Save, Load, Reset, and status. Implement serialization and storage explicitly. Do not assume the built-in `ConfigurationSaving` or `Window:LoadConfiguration()` APIs are ready.
- **Profile UI:** use a dropdown or buttons and keep the selected profile in application-owned state. Implement profile switching and state loading explicitly. Do not rely on the built-in `Profiles` picker.
- **Key UI:** use `CreateInput` and `CreateButton` for entry and submission. Put validation in the application callback. Do not use `KeySystem`, `KeySettings`, or `Velo:ShowKeyPrompt`.
- **Discord UI:** use buttons or other elements and implement the requested app flow in callbacks. Do not use the `Discord` window option or `Velo:ShowDiscordPrompt`.

Do not present a UI-only control as a working save, authentication, profile, or invite feature. Implement its behavior before describing it as functional.

## Other public methods

- `Window:SetTheme(nameOrThemeTable)` (also available as `ModifyTheme`): built-in names are `Dark`, `Light`, `Amethyst`, `Ocean`, `Green`, and `Amber`. Custom themes use the keys `base`, `panel`, `card`, `hi`, `line`, `edge`, `pop`, `text`, `sub`, `accent`, and `on`, with `Color3` values.
- `Window:SetVisibility(bool)`, `Window:Minimize()`, `Window:SetToggleKey(key)`, and `Window:Destroy()`.
- `Velo:Notify({ Title, Content, Duration, Actions })`; each action is `{ Name, Callback }`. Duration defaults to 4 seconds.
- `Velo:ShowLoading(title, subtitle)` starts the loading screen asynchronously.
- `Velo:ShowDiscordPrompt(invite)` and `Velo:ShowKeyPrompt(settings)` exist but are incomplete legacy APIs; do not use them for new work. Build these flows from normal elements instead.

## Repository rules for AI agents

1. Treat `src/` as the source of truth. Do not make an isolated change to generated `Velo.lua`.
2. After changing source modules, regenerate the distribution with `python tools/build.py`. Commit the matching source and `Velo.lua` changes together.
3. Put each element implementation in `src/elements/<name>.lua` and add its import to `src/window/tabs.lua` so the constructor is loaded.
4. Keep element-specific layout changes inside that element. Avoid changing shared row, card, popup, or container layout to fix one control unless the shared behavior is the verified cause.
5. Preserve Luau conventions already used here: `import("path/name")`, Roblox `Enum`/`UDim2` APIs, callbacks through the existing `run` helper, and configuration registration through the container helpers.
6. When changing an option, callback shape, setter, or behavior, update this guide, `README.md`, and `example.lua` where applicable.
7. When a version bump is requested, update `src/core/library.lua` and rebuild `Velo.lua`. The example prints the version dynamically; do not hard-code a separate version there.
8. Do not claim Roblox runtime behavior was tested unless it was actually run in Roblox Studio. Source inspection and bundle generation are not runtime tests.

## Development commands

Rebuild the single-file release after source changes:

```sh
python tools/build.py
```

The build script embeds local icon assets as Base64 and bundles all modules reachable from `src/init.lua`.


