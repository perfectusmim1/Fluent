local Library = loadstring(game:HttpGet("https://github.com/perfectusmim1/Fluent/releases/latest/download/Fluent.luau"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/perfectusmim1/Fluent/main/Addons/SaveManager.luau"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/perfectusmim1/Fluent/main/Addons/InterfaceManager.luau"))()
local ExtraSetting = loadstring(game:HttpGet("https://raw.githubusercontent.com/perfectusmim1/Fluent/main/Addons/ExtraSetting.luau"))()

local Window = Library:Window({
	Title = `Fluent {Library.Version}`,
	SubTitle = "by Perfectus",
	TabWidth = 160,
	Size = UDim2.fromOffset(580, 460),
	Resize = true,
	Acrylic = true,
	Theme = "Vynixu",
	MinimizeKey = Enum.KeyCode.RightControl,
	HideButton = true,
	Transparency = false,

	-- Mode 1: Static key (uncomment to enable)
	-- KeySystem = {
	-- 	Title = "Fluent Key System",
	-- 	Note = "Enter your key to continue.",
	-- 	SaveKey = true,
	-- 	Key = "fluent",
	-- 	URL = "https://github.com/perfectusmim1/Fluent",
	-- 	Thumbnail = {
	-- 		Image = "rbxassetid://8992230677",
	-- 		Title = "Fluent",
	-- 	},
	-- },

	-- Mode 2: Custom validator (uncomment to enable)
	-- KeySystem = {
	-- 	Title = "Fluent Key System",
	-- 	Note = "Enter the secret password.",
	-- 	SaveKey = true,
	-- 	KeyValidator = function(key)
	-- 		return key == "mypassword"
	-- 	end,
	-- },

	-- Mode 3: API services (uncomment and fill your credentials)
	-- KeySystem = {
	-- 	Title = "Fluent Key System",
	-- 	Note = "Choose a gateway to get your key.",
	-- 	SaveKey = true,
	-- 	AllowWhitelist = true,
	-- 	API = {
	-- 		{ Type = "platoboost", ServiceId = "your-service-id", Secret = "your-secret" },
	-- 		{ Type = "pandadevelopment", ServiceId = "your-service-id" },
	-- 		{ Type = "luarmor", ScriptId = "your-script-id" },
	-- 		{ Type = "junkiedevelopment", ServiceId = "your-service-id", ApiKey = "your-api-key", Provider = "your-provider" },
	-- 	},
	-- },
})

-- Fluent includes Lucide 0.469.0 (1,544 icons) and Phosphor 2.1.0 (9,072 icons).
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

local Options = Library.Options

-- SubTabBar inside Main tab
local SubTabContainers = Tabs.Main:AddSubTabBar({
	SubTabs = { "SubTab A", "SubTab B", "SubTab C" },
	Default = "SubTab A",
})

SubTabContainers["SubTab A"]:AddToggle("Toggle_A1", { Title = "Example Toggle A1", Default = false })
SubTabContainers["SubTab B"]:AddToggle("Toggle_B1", { Title = "Example Toggle B1", Default = false })
SubTabContainers["SubTab C"]:AddToggle("Toggle_C1", { Title = "Example Toggle C1", Default = false })

-- SubTabBar with Sections inside SubTabs tab
local DemoContainers = Tabs.SubTabs:AddSubTabBar({
	SubTabs = { "Tab 1", "Tab 2", "Tab 3" },
	Default = "Tab 1",
})

for _, tabName in ipairs({ "Tab 1", "Tab 2", "Tab 3" }) do
	local container = DemoContainers[tabName]
	local key = tabName:gsub(" ", "")
	local section = container:AddSection(tabName .. " Group")

	section:AddToggle("Toggle_Demo" .. key, {
		Title = "Option for " .. tabName,
		Default = false,
	})

	section:AddButton({
		Title = "Run Test",
		Callback = function()
			print("Running test for " .. tabName)
		end,
	})
end

Library:Notify({
	Title = "Fluent",
	Content = "The script has been loaded.",
	SubContent = "by Perfectus",
	Duration = 5,
})

local MainSection = Tabs.Main:AddSection("Elements")

local Paragraph = MainSection:AddParagraph("Paragraph", {
	Title = "Paragraph",
	Content = "This is a paragraph.\nSecond line!",
})

Paragraph:SetValue("This paragraph text is changed!")

MainSection:AddParagraph("AlignedParagraph", {
	Title = "Aligned Paragraph",
	Content = "This is a paragraph with center alignment!",
	TitleAlignment = "Middle",
	ContentAlignment = Enum.TextXAlignment.Center,
})

MainSection:AddDivider()
MainSection:AddSpace({ Columns = 1 })

MainSection:AddButton({
	Title = "Dialog Button",
	Description = "Opens a confirmation dialog",
	Callback = function()
		Window:Dialog({
			Title = "Title",
			Content = "This is a dialog.",
			Buttons = {
				{
					Title = "Confirm",
					Callback = function()
						print("Confirmed the dialog.")
					end,
				},
				{
					Title = "Cancel",
					Callback = function()
						print("Cancelled the dialog.")
					end,
				},
			},
		})
	end,
})

MainSection:AddButton({
	Title = "Confirm Action",
	Description = "Uses built-in Confirm dialog",
	Confirm = "Are you sure you want to run this action?",
	Callback = function()
		print("Confirmed action!")
	end,
})

local Toggle = MainSection:AddToggle("MyToggle", {
	Title = "Toggle",
	Description = "Standard toggle with embedded keybind",
	Default = false,
})

Toggle:OnChanged(function()
	print("Toggle changed:", Options.MyToggle.Value)
end)

Toggle:Keybind("MyToggleKeybind", {
	Title = "Toggle Keybind",
	Mode = "Toggle",
	Default = "F",
})

local Slider = MainSection:AddSlider("Slider", {
	Title = "Slider",
	Description = "This is a slider",
	Default = 2,
	Min = 0,
	Max = 5,
	Rounding = 1,
	Callback = function(Value)
		print("Slider changed:", Value)
	end,
})

Slider:SetValue(3)

local Dropdown = MainSection:AddDropdown("Dropdown", {
	Title = "Dropdown",
	Values = { "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten" },
	Multi = false,
	Default = 1,
})

Dropdown:SetValue("four")
Dropdown:OnChanged(function(Value)
	print("Dropdown changed:", Value)
end)

local MultiDropdown = MainSection:AddDropdown("MultiDropdown", {
	Title = "Multi Dropdown",
	Description = "You can select multiple values.",
	Values = { "one", "two", "three", "four", "five", "six", "seven" },
	Multi = true,
	Default = { "two", "five" },
})

MultiDropdown:OnChanged(function(Value)
	local Values = {}
	for val, state in next, Value do
		if state then
			Values[#Values + 1] = tostring(val)
		end
	end
	print("MultiDropdown changed:", table.concat(Values, ", "))
end)

local SearchableDropdown = MainSection:AddDropdown("SearchableDropdown", {
	Title = "Searchable Dropdown",
	Description = "Automatically focuses the search box when opened.",
	Values = { "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten" },
	Multi = false,
	Searchable = true,
	FocusSearch = true,
	Default = 1,
})

SearchableDropdown:OnChanged(function(Value)
	print("SearchableDropdown changed:", Value)
end)

local Colorpicker = MainSection:AddColorpicker("Colorpicker", {
	Title = "Colorpicker",
	Default = Color3.fromRGB(96, 205, 255),
})

Colorpicker:OnChanged(function()
	print("Colorpicker changed:", Colorpicker.Value)
end)

local TColorpicker = MainSection:AddColorpicker("TransparencyColorpicker", {
	Title = "Colorpicker (Transparency)",
	Description = "Supports alpha channel and live updates.",
	Transparency = 0,
	UpdateOnChange = true,
	Default = Color3.fromRGB(96, 205, 255),
})

TColorpicker:OnChanged(function()
	print("TColorpicker changed:", TColorpicker.Value, "Transparency:", TColorpicker.Transparency)
end)

local Keybind = MainSection:AddKeybind("Keybind", {
	Title = "Keybind",
	Mode = "Toggle",
	Default = "LeftControl",
	Callback = function(Value)
		print("Keybind clicked:", Value)
	end,
	ChangedCallback = function(New)
		print("Keybind changed:", New)
	end,
})

Keybind:SetValue("MB2", "Toggle")

local Input = MainSection:AddInput("Input", {
	Title = "Input",
	Default = "Default",
	Placeholder = "Type here...",
	Numeric = false,
	Finished = false,
	MaxLength = 64,
	Callback = function(Value)
		print("Input changed:", Value)
	end,
})

Input:OnChanged(function()
	print("Input updated:", Input.Value)
end)

-- Addons setup
SaveManager:SetLibrary(Library)
InterfaceManager:SetLibrary(Library)
ExtraSetting:SetLibrary(Library)

SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({})

InterfaceManager:SetFolder("Perfectus")
SaveManager:SetFolder("Perfectus/ExampleHub")
ExtraSetting:SetFolder("Perfectus")

-- Optional: set your own script URL for Auto Execute on teleport/rejoin
-- ExtraSetting.AutoExecuteUrl = "https://raw.githubusercontent.com/perfectusmim1/Fluent/main/Example.luau"

InterfaceManager:BuildInterfaceSection(Tabs.Settings)
SaveManager:BuildConfigSection(Tabs.Settings)
ExtraSetting:BuildExtraSection(Tabs.Extra)

ExtraSetting:SetAFKInfo("Players", function()
	return "Players online", #game:GetService("Players"):GetPlayers()
end)

ExtraSetting:SetAFKInfo("Game", function()
	return "Place ID", game.PlaceId
end)

Window:SelectTab(1)

SaveManager:LoadAutoloadConfig()
