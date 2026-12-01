# Fluent

![Fluent Title](Assets/darkmode.png#gh-dark-mode-only)
![Fluent Title](Assets/lightmode.png#gh-light-mode-only)

A modern, customizable Roblox UI library by **Perfectus** with 58 built-in themes, 10,616 icons (Lucide + Phosphor), a built-in multi-mode key system, acrylic blur effects, mobile support, and powerful addons.

## Installation

### Loadstring (Executor)

```lua
local Fluent = loadstring(game:HttpGet("https://github.com/perfectusmim1/Fluent/releases/latest/download/Fluent.luau"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/perfectusmim1/Fluent/main/Addons/SaveManager.luau"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/perfectusmim1/Fluent/main/Addons/InterfaceManager.luau"))()
local ExtraSetting = loadstring(game:HttpGet("https://raw.githubusercontent.com/perfectusmim1/Fluent/main/Addons/ExtraSetting.luau"))()
```

> [!TIP]
> Latest CI builds from every commit are also published on the `builds` branch:
> `https://raw.githubusercontent.com/perfectusmim1/Fluent/builds/Fluent.luau`

### Wally (Roblox Studio)

```toml
[dependencies]
Fluent = "perfectus/fluent@1.0.5"
```

## Features

- **58 Built-in Themes** (default: `Vynixu`) with instant runtime theme switching
- **10,616 Icons** — Lucide 0.469.0 (1,544) + Phosphor 2.1.0 (9,072)
- **11 Element Types** — `Button`, `Toggle` (with optional `Confirm` dialog & embedded `Keybind`), `Slider`, `Dropdown` (searchable, multi-select, custom `Displayer`, any value type), `Colorpicker` (`Transparency` & `UpdateOnChange`), `Keybind`, `Input` (`Numeric`, `Min`, `Max`, `MaxLength`, `ClearOnFocusLost`), `Paragraph`, `Divider`, `Space`, and `SubTabBar`
- **Key System** — Static keys, custom `KeyValidator`, whitelist auto-check (`AllowWhitelist`), and API providers (`platoboost`, `pandadevelopment`, `luarmor`, `junkiedevelopment`)
- **Window Ergonomics** — Resizable window (`Resize = true`), bottom drag pill, floating draggable minimize button (hold 3s to reset size & position), intro/outro animations, glass transparency, and `DepthOfFieldEffect` acrylic blur
- **Addons**:
  - `SaveManager` — JSON config profiles, autoload, overwrite/delete confirmation dialogs, `Reset to default`, `Clear autoload`, automatic ignoring of `ExtraSetting_*` options
  - `InterfaceManager` — Persists theme, acrylic, transparency, and minimize keybind
  - `ExtraSetting` — Utilities (`WalkSpeed`, `JumpPower`, `Noclip`, `Disable Purchase Prompts`, `Auto Reconnect`, `Links`, `Tips & Announcements`) and Performance & Automation (`Unlock FPS`, `FPS Boost`, `FPS Overlay`, `AFK Mode`, `Auto AFK Mode`, `Auto Rejoin`, `Auto Execute`)
- **Lune Build System** — Automated bundling & minification to `Distribution/Fluent.luau` and `Distribution/Fluent.rbxm`

## Quick Start

```lua
local Fluent = loadstring(game:HttpGet("https://github.com/perfectusmim1/Fluent/releases/latest/download/Fluent.luau"))()

local Window = Fluent:CreateWindow({
	Title = `Fluent {Fluent.Version}`,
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

Tabs.Main:AddButton({
	Title = "Hello",
	Description = "Click me",
	Callback = function()
		Fluent:Notify({
			Title = "Fluent",
			Content = "Hello from Perfectus!",
			Duration = 3,
		})
	end,
})

Window:SelectTab(1)
```

## Documentation & Examples

- [**Full Documentation**](documentation.md)
- [**Example Script (Executor)**](Example.luau)
- [**Example Script (Studio)**](Example.client.luau)

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/perfectusmim1/Fluent/main/Example.luau"))()
```

## License

MIT License — Copyright (c) 2024-present Perfectus. See [LICENSE](LICENSE).
