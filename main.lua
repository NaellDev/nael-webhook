-- Nama File: main.lua
-- Deskripsi: Panel GUI Lua Roblox untuk Kustomisasi Penuh Webhook Embed Fish It
-- Versi: 4.0.0

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FishItCustomEmbedWebhook"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -260)
MainFrame.Size = UDim2.new(0, 400, 0, 520)
MainFrame.Active = true
MainFrame.Draggable = true

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = MainFrame
TitleLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
TitleLabel.Size = UDim2.new(0, 400, 0, 35)
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.Text = "Fish It Full Custom Embed Panel"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 16

local function createTextBox(placeholder, yPos, defaultText)
    local tb = Instance.new("TextBox")
    tb.Parent = MainFrame
    tb.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    tb.Position = UDim2.new(0, 15, 0, yPos)
    tb.Size = UDim2.new(0, 370, 0, 28)
    tb.Font = Enum.Font.SourceSans
    tb.PlaceholderText = placeholder
    tb.Text = defaultText or ""
    tb.TextColor3 = Color3.fromRGB(255, 255, 255)
    tb.TextSize = 13
    return tb
end

local WebhookInput = createTextBox("Discord Webhook URL", 45, "")
local EmbedTitleInput = createTextBox("Embed Title (cth: Mainnya Hebat !)", 78, "Mainnya Hebat !")
local EmbedDescInput = createTextBox("Embed Desc (cth: 👤 {player} - (🦈 {fish}))", 111, "👤 {player} - (🦈 {fish}) !")
local NameInput = createTextBox("Player Name", 144, LocalPlayer.Name)
local FishInput = createTextBox("Fish Name", 177, "Tribunal Withering Core")
local MutationInput = createTextBox("Mutation", 210, "GHOST")
local WeightInput = createTextBox("Weight", 243, "1.10M kg")
local RarityInput = createTextBox("Rarity", 276, "Secret")
local ChanceInput = createTextBox("Chance", 309, "1 in 5M")
local MapInput = createTextBox("Map", 342, "Throne Room")
local FooterInput = createTextBox("Footer Text", 375, "2026 - FULL CUSTOM SYSTEM")

local SendButton = Instance.new("TextButton")
SendButton.Parent = MainFrame
SendButton.BackgroundColor3 = Color3.fromRGB(0, 150, 100)
SendButton.Position = UDim2.new(0, 15, 0, 415)
SendButton.Size = UDim2.new(0, 370, 0, 35)
SendButton.Font = Enum.Font.SourceSansBold
SendButton.Text = "Kirim Custom Webhook"
SendButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SendButton.TextSize = 15

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Parent = MainFrame
StatusLabel.BackgroundTransparency = 1
StatusLabel.Position = UDim2.new(0, 15, 0, 460)
StatusLabel.Size = UDim2.new(0, 370, 0, 25)
StatusLabel.Font = Enum.Font.SourceSansItalic
StatusLabel.Text = "Status: Siap diatur..."
StatusLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
StatusLabel.TextSize = 13

local function sendCustomEmbed()
    local url = WebhookInput.Text
    if url == "" or not string.find(url, "discord.com/api/webhooks") then
        StatusLabel.Text = "Status: URL Webhook salah atau kosong!"
        return
    end

    local pName = NameInput.Text
    local fName = FishInput.Text

    -- Replace template di deskripsi kalau dipakai
    local desc = EmbedDescInput.Text
    desc = string.gsub(desc, "{player}", pName)
    desc = string.gsub(desc, "{fish}", fName)

    local data = {
        ["embeds"] = {
            {
                ["title"] = EmbedTitleInput.Text,
                ["description"] = desc,
                ["color"] = 39423,
                ["fields"] = {
                    {["name"] = "🎣 Player:", ["value"] = pName, ["inline"] = false},
                    {["name"] = "🦈 Fish Name:", ["value"] = fName, ["inline"] = false},
                    {["name"] = "⚡ Mutation:", ["value"] = MutationInput.Text, ["inline"] = false},
                    {["name"] = "⚖️ Weight:", ["value"] = WeightInput.Text, ["inline"] = false},
                    {["name"] = "🔥 Rarity:", ["value"] = RarityInput.Text, ["inline"] = false},
                    {["name"] = "🎲 Chance:", ["value"] = ChanceInput.Text, ["inline"] = false},
                    {["name"] = "🗺️ Map:", ["value"] = MapInput.Text, ["inline"] = false}
                },
                ["footer"] = {
                    ["text"] = FooterInput.Text
                }
            }
        }
    }
    
    local body = HttpService:JSONEncode(data)
    local requestFunc = syn and syn.request or request or http_request
    
    if requestFunc then
        local success = pcall(function()
            requestFunc({
                Url = url,
                Method = "POST",
                Headers = {["Content-Type"] = "application/json"},
                Body = body
            })
        end)
        if success then
            StatusLabel.Text = "Status: Custom embed berhasil dikirim!"
        else
            StatusLabel.Text = "Status: Gagal kirim request HTTP!"
        end
    else
        StatusLabel.Text = "Status: Executor lu nggak support request!"
    end
end

SendButton.MouseButton1Click:Connect(sendCustomEmbed)