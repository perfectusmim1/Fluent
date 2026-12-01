local Library = loadstring(game:HttpGet("http://127.0.0.1:8080/Fluent/Distribution/Fluent.luau"))()
local SaveManager = loadstring(game:HttpGet("http://127.0.0.1:8080/Fluent/Addons/SaveManager.luau"))()
local InterfaceManager = loadstring(game:HttpGet("http://127.0.0.1:8080/Fluent/Addons/InterfaceManager.luau"))()
local ExtraSetting = loadstring(game:HttpGet("http://127.0.0.1:8080/Fluent/Addons/ExtraSetting.luau"))()

local Window = Library:Window({
	Title = `Fluent {Library.Version}`,
	SubTitle = "by Perfectus",
	TabWidth = 160,
	Size = UDim2.fromOffset(830, 525),
	Resize = true,
	Theme = "Vynixu",
	MinimizeKey = Enum.KeyCode.RightControl,
	HideButton = true,
})

local Tabs = {
	Main = Window:CreateTab({
		Title = "Main",
		Icon = "phosphor-users-bold",
	}),
	SubTabs = Window:CreateTab({
		Title = "SubTabs",
		Icon = "layers",
	}),
	Extra = Window:CreateTab({
		Title = "Extra",
		Icon = "wrench",
	}),
	Settings = Window:CreateTab({
		Title = "Settings",
		Icon = "settings",
	}),
}

local SubTabContainers = Tabs.Main:AddSubTabBar({
	SubTabs = { "SubTab A", "SubTab B", "SubTab C" },
	Default = "SubTab A",
})

SubTabContainers["SubTab A"]:AddToggle("Toggle_A1", { Title = "Example Toggle A1", Default = false })
SubTabContainers["SubTab B"]:AddToggle("Toggle_B1", { Title = "Example Toggle B1", Default = false })
SubTabContainers["SubTab C"]:AddToggle("Toggle_C1", { Title = "Example Toggle C1", Default = false })

SaveManager:SetLibrary(Library)
InterfaceManager:SetLibrary(Library)
ExtraSetting:SetLibrary(Library)

SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({})

InterfaceManager:SetFolder("Perfectus")
SaveManager:SetFolder("Perfectus/LocalTest")
ExtraSetting:SetFolder("Perfectus")

InterfaceManager:BuildInterfaceSection(Tabs.Settings)
SaveManager:BuildConfigSection(Tabs.Settings)
ExtraSetting:BuildExtraSection(Tabs.Extra)

Window:SelectTab(1)

Library:Notify({
	Title = "Fluent",
	Content = "Local test script loaded.",
	Duration = 5,
})

SaveManager:LoadAutoloadConfig()
