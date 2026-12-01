# Fluent Documentation

**Fluent** is a modern, customizable Roblox UI library by **Perfectus** with 11 element types, 58 built-in themes, 10,616 icons, a multi-mode key system, acrylic blur effects, mobile support, and configuration/utility addons.

---

## Features

- Smooth spring animations (Flipper + TweenService) with window intro/outro transitions
- 11 UI elements: `Button`, `Toggle`, `Slider`, `Dropdown`, `Colorpicker`, `Keybind`, `Input`, `Paragraph`, `Divider`, `Space`, `SubTabBar`
- 58 built-in themes (default: `"Vynixu"`)
- 10,616 icons: Lucide 0.469.0 (1,544) + Phosphor 2.1.0 (9,072)
- Acrylic frosted glass blur (`DepthOfFieldEffect`) & glass transparency mode
- Floating draggable minimize button (hold 3 seconds to reset window position and size)
- Bottom drag pill and bottom-right resize handle (`Resize = true`)
- Built-in key system with 3 validation modes, `AllowWhitelist`, and 4 API service integrations
- Notification system with buttons and custom sounds
- Modal dialog system with optional `Yield = true`
- Addons: `SaveManager`, `InterfaceManager`, `ExtraSetting`
- PC, Console, and Mobile layout support
- Lune build pipeline (`Distribution/Fluent.luau` & `Distribution/Fluent.rbxm`)

---

# Installation

## Loadstring (Executor)

```lua
local Fluent = loadstring(game:HttpGet("https://github.com/perfectusmim1/Fluent/releases/latest/download/Fluent.luau"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/perfectusmim1/Fluent/main/Addons/SaveManager.luau"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/perfectusmim1/Fluent/main/Addons/InterfaceManager.luau"))()
local ExtraSetting = loadstring(game:HttpGet("https://raw.githubusercontent.com/perfectusmim1/Fluent/main/Addons/ExtraSetting.luau"))()
```

Latest CI build from the `builds` branch:

```lua
local Fluent = loadstring(game:HttpGet("https://raw.githubusercontent.com/perfectusmim1/Fluent/builds/Fluent.luau"))()
```

## Wally (Roblox Studio)

```toml
[dependencies]
Fluent = "perfectus/fluent@1.0.5"
```

---

# Quick Start

```lua
local Fluent = loadstring(game:HttpGet("https://github.com/perfectusmim1/Fluent/releases/latest/download/Fluent.luau"))()

local Window = Fluent:CreateWindow({
	Title = "My Script",
	SubTitle = "by Perfectus",
	TabWidth = 160,
	Size = UDim2.fromOffset(580, 460),
	Resize = true,
	Acrylic = false,
	Theme = "Vynixu",
	MinimizeKey = Enum.KeyCode.RightControl,
	HideButton = true,
})

local Tabs = {
	Main = Window:AddTab({ Title = "Main", Icon = "home" }),
	Settings = Window:AddTab({ Title = "Settings", Icon = "settings" }),
}

local Options = Fluent.Options

Tabs.Main:AddButton({
	Title = "Hello",
	Description = "Click me",
	Callback = function()
		print("Hello from Fluent!")
	end,
})

Window:SelectTab(1)
```

---

# Creating Window

```lua
local Window = Fluent:CreateWindow(Config)
```

`Fluent:CreateWindow()`, `Fluent:Window()`, and `Fluent:AddWindow()` are aliases and can only be called once per instance.

## Window Config

| Option | Type | Default | Description |
|---|---|---|---|
| `Title` | `string?` | Game name or `"Fluent"` | Window title text |
| `SubTitle` | `string?` | `"by Perfectus"` | Subtitle beside title |
| `TabWidth` | `number?` | `160` | Width of the tab sidebar |
| `Size` | `UDim2?` | `UDim2.fromOffset(470, 300)` | Initial window size |
| `MinSize` | `Vector2?` | `Vector2.new(470, 300)` | Minimum window size when resizing |
| `Resize` | `boolean?` | `false` | Scales window proportionally (`1920x1080`) and enables bottom-right resize handle |
| `MinimizeKey` | `Enum.KeyCode \| string?` | `Enum.KeyCode.RightControl` | Key to toggle window visibility |
| `Acrylic` | `boolean?` | `false` | Enable acrylic blur effect (`DepthOfFieldEffect`) |
| `Theme` | `string?` | `"Vynixu"` | Initial theme name |
| `Transparency` | `boolean?` | `false` | Enable glass transparency effect (`0.35` background transparency) |
| `Mobile` | `table?` | Auto eye icon + `45x45` | Floating button config (`{ GetIcon, Size }`) |
| `HideButton` | `boolean?` | `nil` | `nil` = mobile only, `true` = always visible, `false` = hidden |
| `KeySystem` | `table?` | `nil` | Key system configuration (omit to disable) |
| `KeyFolder` | `string?` | `"FluentTemp"` | Folder for saved key files |

### Mobile Config

| Option | Type | Description |
|---|---|---|
| `GetIcon` | `(IsMinimized: boolean) -> { Image: string, ImageRectOffset: Vector2, ImageRectSize: Vector2 }` | Returns floating button icon data |
| `Size` | `UDim2` | Floating button size (e.g. `UDim2.fromOffset(45, 45)`) |

---

## Key System Config

Include `KeySystem` in the Window config to require key verification before the main window opens.

| Option | Type | Description |
|---|---|---|
| `Title` | `string?` | Popup title (default: `"Key System"`) |
| `Note` | `string?` | Description text below the title |
| `URL` | `string?` | `"Get Key"` button link (when not using `API`) |
| `SaveKey` | `boolean?` | Persist validated key per HWID in `KeyFolder` |
| `KeyFolder` | `string?` | Override folder for saved key file (default: `"FluentTemp"`) |
| `AllowWhitelist` | `boolean?` | Auto-verify HWID against configured `API` services before showing dialog |
| `Key` | `string \| {string}?` | Mode 1: static key or list of valid keys |
| `KeyValidator` | `(string) -> boolean?` | Mode 2: custom validation callback |
| `API` | `{table}?` | Mode 3: list of key provider configs |
| `Thumbnail` | `table?` | Side image: `{ Image: string, Width?: number, Title?: string }` |

### API Service Config

Each entry in `KeySystem.API` accepts optional `Title` and `Icon` overrides alongside provider keys:

| `Type` | Required / Optional Fields |
|---|---|
| `platoboost` | `ServiceId`, `Secret`, `Title?`, `Icon?` |
| `pandadevelopment` | `ServiceId`, `Title?`, `Icon?` |
| `luarmor` | `ScriptId`, `Discord?`, `Title?`, `Icon?` |
| `junkiedevelopment` | `ServiceId`, `ApiKey`, `Provider`, `Title?`, `Icon?` |

### Key System Example

```lua
local Window = Fluent:CreateWindow({
	Title = "My Script",
	SubTitle = "by Perfectus",
	KeySystem = {
		Title = "Key System",
		Note = "Enter your key to continue.",
		Key = { "key1", "key2" },
		URL = "https://github.com/perfectusmim1/Fluent",
		SaveKey = true,
		Thumbnail = {
			Image = "rbxassetid://8992230677",
			Title = "Fluent",
		},
	},
})
```

---

# Library API

## Properties

| Property | Type | Description |
|---|---|---|
| `Version` | `string` | Library version (`"1.0.5"`) |
| `Options` | `table` | All registered elements indexed by `Idx` |
| `Themes` | `{string}` | Available theme names |
| `CreatedWindow` | `table?` | Active Window instance |
| `UIContainer` | `Instance` | Resolved parent container (`gethui`, `CoreGui`, `PlayerGui`, or `StarterGui`) |
| `Utilities` | `table` | Helpers (`Resize`, `Truncate`, `Round`, `GetIcon`, `Prettify`, `Clone`, `GetOS`) |
| `Connections` | `{RBXScriptConnection}` | Tracked connections cleaned on unload |
| `Unloaded` | `boolean` | `true` after `Fluent:Destroy()` |
| `Loaded` | `boolean` | `true` while active |
| `Theme` | `string` | Active theme name |
| `DialogOpen` | `boolean` | Whether a modal dialog is open |
| `UseAcrylic` | `boolean` | Whether acrylic was enabled at creation |
| `Acrylic` | `boolean` | Current acrylic blur state |
| `Transparency` | `boolean` | Current glass transparency state |
| `MinimizeKey` | `Enum.KeyCode \| string` | Active minimize keybind |
| `GUI` | `ScreenGui` | Root ScreenGui instance |
| `OnUnload` | `Signal` | Fired when `Destroy()` starts |
| `PostUnload` | `Signal` | Fired after destroy fade completes |
| `ThemeChanged` | `Signal` | Fired with theme name when theme changes |

## Methods

| Method | Arguments | Description |
|---|---|---|
| `CreateWindow(Config)` | `Config: table` | Create the main window (`Window` / `AddWindow` aliases) |
| `SetTheme(Name)` | `Name: string` | Switch active theme |
| `Destroy()` | `--` | Fade out and unload the library |
| `ToggleAcrylic(Value)` | `Value: boolean` | Toggle acrylic blur |
| `ToggleTransparency(Value)` | `Value: boolean` | Toggle glass transparency |
| `Notify(Config)` | `Config: table` | Show a notification |
| `SafeCallback(Function, ...)` | `fn, ...any` | Spawn callback with `pcall` and error notification |

## Utilities

| Method | Signature | Description |
|---|---|---|
| `Resize(X, Y)` | `(number, number) -> (number, number)` | Scale pixel dimensions relative to `1920x1080` |
| `Truncate(n, d, r)` | `(number, number?, boolean?) -> number` | Truncate or round decimals |
| `Round(n, f)` | `(number, number?) -> number` | Round to `f` decimal places |
| `GetIcon(Name)` | `(string) -> { Image, ImageRectSize, ImageRectOffset }?` | Lookup Lucide or Phosphor icon |
| `Prettify(v)` | `(EnumItem \| string \| number) -> string \| number` | Format PascalCase / Enum names |
| `Clone(v)` | `(any) -> (any, boolean)` | Deep clone tables, functions (`clonefunction`), or instances (`cloneref`) |
| `GetOS()` | `() -> string` | Returns `"Windows"`, `"macOS"`, `"Mobile"`, `"Xbox"`, `"PlayStation"`, `"Console"`, `"MetaHorizon"`, or `"Unknown"` |

---

# Tabs and Sections

## Creating Tabs

```lua
local Tabs = {
	Main = Window:AddTab({ Title = "Main", Icon = "home" }),
	Settings = Window:AddTab({ Title = "Settings", Icon = "settings" }),
}
```

`Window:Tab`, `Window:AddTab`, and `Window:CreateTab` are aliases. Tab icons accept Lucide/Phosphor names, `rbxassetid://...`, or `rbxasset://...`.

## Selecting Tabs

```lua
Window:SelectTab(1)         -- by 1-based index
Window:SelectTab(Tabs.Main) -- by tab object
```

## Creating Sections

```lua
local Section = Tabs.Main:AddSection("Farming")

Section:AddButton({
	Title = "Run Action",
	Callback = function() end,
})
```

---

# Elements

Elements can be created on a `Tab`, `Section`, or `SubTabContainer` using `:Add<Element>(Id, Config)` or `:Create<Element>(Id, Config)`. Elements created with an `Id` are stored in `Fluent.Options[Id]`.

## Button

```lua
local Button = Tabs.Main:AddButton({
	Title = "Click Me",
	Description = "Runs a callback",
	Confirm = "Are you sure you want to continue?", -- optional confirmation dialog
	Callback = function()
		print("Clicked!")
	end,
})
```

| Option | Type | Description |
|---|---|---|
| `Title` | `string` | Button title |
| `Description` | `string?` | Subtitle text |
| `Confirm` | `string?` | Confirmation prompt shown in a dialog before running `Callback` |
| `Callback` | `function` | Fired on click (or confirmation) |

## Toggle

```lua
local Toggle = Tabs.Main:AddToggle("MyToggle", {
	Title = "Auto Farm",
	Description = "Toggle description",
	Default = false,
	Confirm = "Enable Auto Farm?", -- optional confirmation when enabling
	Callback = function(state)
		print("Toggle:", state)
	end,
})

Toggle:SetValue(true)
Toggle:OnChanged(function(val)
	print("Changed:", val)
end)
```

### Embedded Keybind

```lua
local ToggleKeybind = Toggle:Keybind("MyToggleKeybind", {
	Title = "Keybind",
	Mode = "Toggle",
	Default = "LeftControl",
	Callback = function(value)
		print("Keybind toggled:", value)
	end,
})
```

## Slider

```lua
local Slider = Tabs.Main:AddSlider("MySlider", {
	Title = "Speed",
	Description = "Editable by dragging or typing",
	Default = 2,
	Min = 0,
	Max = 10,
	Rounding = 1,
	Callback = function(value)
		print("Slider:", value)
	end,
})

Slider:SetValue(5)
Slider:OnChanged(function(value) end)
```

## Dropdown

Single or multi-select dropdown with search filtering, custom displayers, and support for any Lua value type.

```lua
local Dropdown = Tabs.Main:AddDropdown("MyDropdown", {
	Title = "Target",
	Description = "Select one option",
	Values = { "one", "two", "three" },
	Multi = false,
	Default = 1,
	Searchable = true,
	FocusSearch = true,
	SearchPlaceholder = "Search...",
	AutoDeselect = false,
	AllowNull = false,
	Callback = function(value)
		print("Selected:", value)
	end,
})
```

| Option | Type | Default | Description |
|---|---|---|---|
| `Title` | `string` | `--` | Dropdown label |
| `Description` | `string?` | `--` | Description text |
| `Values` | `{any}?` | `{}` | Options list (strings, numbers, instances, enums, tables) |
| `Multi` | `boolean?` | `false` | Allow multiple selections (`{ [val] = true }`) |
| `Default` | `any \| {any}?` | `nil` | Initial value or array/map of values |
| `Searchable` | `boolean?` | `false` | Show search input inside dropdown |
| `FocusSearch` | `boolean?` | `false` | Auto-focus search box on open |
| `SearchPlaceholder` | `string?` | `"Search..."` | Search input placeholder |
| `Displayer` | `(any) -> string?` | `Prettify` | Custom label formatter |
| `AutoDeselect` | `boolean?` | `false` | Clicking active option deselects it |
| `AllowNull` | `boolean?` | `false` | Allow empty selection |
| `Callback` | `(any) -> ()?` | `--` | Fired when selection changes |

Methods: `SetValue(val)`, `SetValues(list)`, `Open()`, `Close()`, `Display()`, `GetActiveValues()`, `OnChanged(fn)`.

## Colorpicker

```lua
local Colorpicker = Tabs.Main:AddColorpicker("MyColor", {
	Title = "ESP Color",
	Description = "Pick a color",
	Default = Color3.fromRGB(96, 205, 255),
	Transparency = 0,       -- omit to hide alpha slider
	UpdateOnChange = true,  -- live callback while dragging
	Callback = function()
		print(Colorpicker.Value, Colorpicker.Transparency)
	end,
})

Colorpicker:SetValueRGB(Color3.fromRGB(0, 255, 140), 0.2)
Colorpicker:SetValue({ H, S, V }, transparency)
```

## Keybind

```lua
local Keybind = Tabs.Main:AddKeybind("MyKeybind", {
	Title = "Keybind",
	Mode = "Toggle", -- "Always", "Toggle", or "Hold"
	Default = "LeftControl", -- or "MB1", "MB2"
	Callback = function(state)
		print("Keybind state:", state)
	end,
	ChangedCallback = function(newKey)
		print("Rebound to:", newKey)
	end,
})
```

Methods: `GetState()`, `SetValue(key, mode)`, `DoClick()`, `OnClick(fn)`, `OnChanged(fn)`.

## Input

```lua
local Input = Tabs.Main:AddInput("MyInput", {
	Title = "Amount",
	Description = "Numeric input with bounds",
	Default = "10",
	Placeholder = "Enter number...",
	Numeric = true,
	Min = 1,
	Max = 100,
	Finished = true,
	MaxLength = 10,
	ClearOnFocusLost = false,
	Callback = function(value)
		print("Input:", value)
	end,
})
```

## Paragraph

```lua
local Paragraph = Tabs.Main:AddParagraph("MyParagraph", {
	Title = "Status",
	Content = "Idle",
	TitleAlignment = "Left",   -- "Left", "Center", "Middle", or Enum.TextXAlignment
	ContentAlignment = "Left",
})

Paragraph:SetValue("Running")
Paragraph:SetContent("Done") -- alias
```

## Divider

```lua
Section:AddDivider()
```

Adapts automatically: horizontal inside Tabs/Sections, vertical inside Groups.

## Space

```lua
Section:AddSpace({ Columns = 2 }) -- 7px per column
```

## SubTabBar

Horizontal pill switcher inside any Tab or Section. Each returned sub-container supports sections and all Fluent elements (and integrates with `SaveManager`).

```lua
local SubTabContainers = Tabs.Main:AddSubTabBar({
	SubTabs = { "Farm", "Boss", "Rewards" },
	Default = "Farm",
})

local FarmSection = SubTabContainers["Farm"]:AddSection("Auto Farm")
FarmSection:AddToggle("AutoFarm", { Title = "Enable", Default = false })
```

---

# Notifications & Dialogs

## Notifications

```lua
local Notif = Fluent:Notify({
	Title = "Notification",
	Content = "Main message",
	SubContent = "Optional subtext",
	Duration = 5, -- nil = persistent
	Buttons = {
		{ Title = "OK", Callback = function() end },
	},
	Sound = {
		SoundId = "rbxassetid://123456789",
	},
})
```

## Dialogs

```lua
Window:Dialog({
	Title = "Confirm",
	Content = "Proceed with this action?",
	Yield = false, -- set true to block until closed
	Buttons = {
		{ Title = "Confirm", Callback = function() end },
		{ Title = "Cancel" },
	},
})
```

---

# Themes

Fluent ships with **58 built-in themes** (`Vynixu` is the default):

`Vynixu`, `Dark`, `Darker`, `Light`, `Quiet Light`, `Aqua`, `Tomorrow Night Blue`, `Abyss`, `Amethyst`, `Amethyst Dark`, `Rose`, `Yaru`, `United Ubuntu`, `Elementary`, `Yaru Dark`, `United GNOME`, `Arc Dark`, `Ambiance`, `Adapta Nokto`, `Monokai`, `Monokai Classic`, `Monokai Vibrant`, `Monokai Dimmed`, `Typewriter`, `Dark Typewriter`, `Kimbie Dark`, `Solarized Dark`, `Solarized Light`, `DuoTone Dark Sea`, `DuoTone Dark Sky`, `DuoTone Dark Space`, `DuoTone Dark Forest`, `DuoTone Dark Earth`, `VSC Dark+`, `VSC Dark Modern`, `VSC Dark High Contrast`, `VSC Light+`, `VSC Light Modern`, `VSC Light High Contrast`, `VSC Red`, `VS Dark`, `VS Light`, `GitHub Dark`, `GitHub Dark Dimmed`, `GitHub Dark Default`, `GitHub Dark High Contrast`, `GitHub Dark Colorblind`, `GitHub Light`, `GitHub Light Default`, `GitHub Light High Contrast`, `GitHub Light Colorblind`, `Viow Arabian`, `Viow Arabian Mix`, `Viow Darker`, `Viow Flat`, `Viow Light`, `Viow Mars`, `Viow Neon`.

```lua
Fluent:SetTheme("Dark")
```

---

# Icons

Fluent includes **10,616 icons** from two icon sets:

- **Lucide 0.469.0** (1,544 icons) — e.g. `"home"`, `"settings"`, `"crosshair"`, `"layers"`
- **Phosphor 2.1.0** (9,072 icons) — prefixed with `phosphor-`, e.g. `"phosphor-users-bold"`, `"phosphor-eye"`

```lua
local IconData = Fluent.Utilities:GetIcon("home")
Window:AddTab({ Title = "Main", Icon = "home" })
```

---

# Addons

## SaveManager

Persists `Toggle`, `Slider`, `Dropdown` (including custom `Displayer` tables), `Colorpicker`, `Keybind`, and `Input` values as JSON under `{Folder}/settings/`. Automatically ignores `ExtraSetting_*` options and provides overwrite/delete confirmation dialogs, **Reset to default**, and **Clear autoload**.

```lua
SaveManager:SetLibrary(Fluent)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({})
SaveManager:SetFolder("Perfectus/MyScript")
SaveManager:BuildConfigSection(Tabs.Settings)
SaveManager:LoadAutoloadConfig()
```

### Methods

| Method | Description |
|---|---|
| `SetLibrary(lib)` | Link the Fluent library |
| `SetFolder(path)` | Set storage root folder |
| `IgnoreThemeSettings()` | Ignore `InterfaceManager` options |
| `SetIgnoreIndexes(list)` | Ignore specific option IDs |
| `Save(name)` / `Load(name)` / `Delete(name)` | Manage named configs |
| `RefreshConfigList()` | Return array of saved config names |
| `CaptureDefaults()` | Snapshot initial option defaults |
| `BuildConfigSection(tab)` | Build config management UI |
| `LoadAutoloadConfig()` | Load saved autoload config if present |

## InterfaceManager

Persists Theme, Acrylic, Transparency, and Minimize keybind in `{Folder}/options.json`.

```lua
InterfaceManager:SetLibrary(Fluent)
InterfaceManager:SetFolder("Perfectus")
InterfaceManager:BuildInterfaceSection(Tabs.Settings)
```

## ExtraSetting

Provides two sections (**Utilities** and **Performance & Automation**) and persists settings to `{Folder}/extra/extra_config.json`.

```lua
ExtraSetting:SetLibrary(Fluent) -- also injects Fluent:Rejoin()
ExtraSetting:SetFolder("Perfectus")

-- Optional custom links (rendered as copy-to-clipboard buttons)
ExtraSetting:SetLinks({
	{ Title = "Documentation", Description = "Copy docs link", Url = "https://github.com/perfectusmim1/Fluent" },
})

-- Optional periodic tip/announcement notifications
ExtraSetting:SetRandomNotify({
	Interval = { Min = 300, Max = 600 },
	Messages = {
		{ Title = "Tip", Content = "Hold the floating button for 3 seconds to reset window position and size." },
	},
})

-- Enables Auto Rejoin timer + Auto Execute on teleport/rejoin
ExtraSetting.AutoExecuteUrl = "https://raw.githubusercontent.com/perfectusmim1/Fluent/main/Example.luau"

ExtraSetting:BuildExtraSection(Tabs.Extra)

ExtraSetting:SetAFKInfo("Players", function()
	return "Players online", #game:GetService("Players"):GetPlayers()
end)
```

### Built-in ExtraSetting Sections

1. **Utilities**:
   - Custom `Links` buttons (when configured)
   - `WalkSpeed` slider (`20–200`) + `Enable WalkSpeed` toggle
   - `JumpPower` slider (`20–200`) + `Enable JumpPower` toggle
   - `Noclip` toggle
   - `Disable Purchase Prompts` toggle
   - `Tips & Announcements` toggle (when `RandomNotifyConfig` is set)
   - `Auto Reconnect` toggle
2. **Performance & Automation**:
   - `Unlock FPS` toggle (when `setfpscap` is available)
   - `FPS Boost` toggle (applies after 5s on startup if saved enabled)
   - `FPS Overlay` toggle (top-right FPS & memory monitor)
   - `AFK Mode` toggle (disables 3D rendering, mutes audio, shows black overlay with stats)
   - `Auto AFK Mode` dropdown (`Disabled`, `10 Seconds`, `1 Minute` .. `30 Minutes`)
   - `Auto Rejoin` dropdown (`Disabled`, `15 Minutes` .. `12 Hours`, shown when `queue_on_teleport` & `AutoExecuteUrl` are set)
   - `Auto Execute` toggle

---

# Window Controls & Lifecycle

- **Reset UI Position & Size**: Hold the floating `HideButton` for 3 seconds without dragging.
- **Drag & Resize**: Drag via the top title bar or bottom drag pill; resize from the bottom-right corner when `Resize = true`.
- **Unload Cleanly**: Check `Fluent.Unloaded` in background loops and call `Fluent:Destroy()` to disconnect all signals and remove GUIs.

---

# Complete Example

See [Example.luau](Example.luau) for a full executor script and [Example.client.luau](Example.client.luau) for a Roblox Studio `LocalScript`.

---

# License

MIT License — Copyright (c) 2024-present Perfectus. See [LICENSE](LICENSE).
