local Library = {}

-- [[ UTILS ]] --
local function GetIcon(path)
    if type(path) == "string" and string.find(path, "https://") then
        if writefile and getcustomasset then
            local name = "custom_icon_" .. tick() .. ".png"
            writefile(name, game:HttpGet(path))
            return getcustomasset(name)
        end
    end
    return path
end

local function Round(obj, radius)
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, radius or 8)
    Corner.Parent = obj
end

-- [[ MAIN FUNCTION ]] --
function Library:Init(Settings)
    -- Xử lý Key (Fetch API hoặc Literal)
    local CorrectKey = ""
    if Settings.Launcher.Key.FetchApi then
        CorrectKey = game:HttpGet(Settings.Launcher.Key.Data)
    else
        CorrectKey = Settings.Launcher.Key.Data
    end

    local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
    
    -- [[ LAUNCHER UI ]] --
    local LauncherFrame = Instance.new("Frame", ScreenGui)
    LauncherFrame.Size = UDim2.new(0, 320, 0, 220)
    LauncherFrame.Position = UDim2.new(0.5, -160, 0.5, -110)
    LauncherFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    Round(LauncherFrame, 10)

    -- Icon Launcher
    local L_Icon = Instance.new("ImageLabel", LauncherFrame)
    L_Icon.Size = UDim2.new(0, 40, 0, 40)
    L_Icon.Position = UDim2.new(0, 15, 0, 15)
    L_Icon.BackgroundTransparency = 1
    L_Icon.Image = GetIcon(Settings.Launcher.Icon)

    -- Title & Subtitle
    local L_Title = Instance.new("TextLabel", LauncherFrame)
    L_Title.Text = Settings.Launcher.Title
    L_Title.Size = UDim2.new(0, 200, 0, 20)
    L_Title.Position = UDim2.new(0, 65, 0, 15)
    L_Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    L_Title.TextXAlignment = Enum.TextXAlignment.Left
    L_Title.Font = Enum.Font.GothamBold
    L_Title.BackgroundTransparency = 1

    local L_Sub = Instance.new("TextLabel", LauncherFrame)
    L_Sub.Text = Settings.Launcher.Subtitle
    L_Sub.Size = UDim2.new(0, 200, 0, 20)
    L_Sub.Position = UDim2.new(0, 65, 0, 35)
    L_Sub.TextColor3 = Color3.fromRGB(180, 180, 180)
    L_Sub.TextXAlignment = Enum.TextXAlignment.Left
    L_Sub.Font = Enum.Font.Gotham
    L_Sub.BackgroundTransparency = 1

    -- Input & Buttons
    local KeyInput = Instance.new("TextBox", LauncherFrame)
    KeyInput.PlaceholderText = Settings.Launcher.InputText
    KeyInput.Size = UDim2.new(1, -40, 0, 40)
    KeyInput.Position = UDim2.new(0, 20, 0, 80)
    KeyInput.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
    Round(KeyInput, 6)

    local GetKeyBtn = Instance.new("TextButton", LauncherFrame)
    GetKeyBtn.Name = "GetKey"
    GetKeyBtn.Text = Settings.Launcher.GetKeyName
    GetKeyBtn.Size = UDim2.new(0, 135, 0, 35)
    GetKeyBtn.Position = UDim2.new(0, 20, 0, 140)
    GetKeyBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    GetKeyBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    Round(GetKeyBtn, 6)

    local VerifyBtn = Instance.new("TextButton", LauncherFrame)
    VerifyBtn.Name = "Verify"
    VerifyBtn.Text = Settings.Launcher.VerifyName
    VerifyBtn.Size = UDim2.new(0, 135, 0, 35)
    VerifyBtn.Position = UDim2.new(1, -155, 0, 140)
    VerifyBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
    VerifyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Round(VerifyBtn, 6)

    -- [[ LIBRARY INTERFACE ]] --
    local function LoadMainLib()
        LauncherFrame:Destroy()
        
        local MainFrame = Instance.new("Frame", ScreenGui)
        MainFrame.Size = UDim2.new(0, Settings.Library.DefaultWidth, 0, Settings.Library.DefaultHeight)
        MainFrame.Position = UDim2.new(0.5, -250, 0.5, -175)
        MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        Round(MainFrame, 12)

        -- Title bar & Search bar
        local TopBar = Instance.new("Frame", MainFrame)
        TopBar.Size = UDim2.new(1, 0, 0, 50)
        TopBar.BackgroundTransparency = 1

        local LibTitle = Instance.new("TextLabel", TopBar)
        LibTitle.Text = Settings.Library.MainTitle
        LibTitle.Size = UDim2.new(1, -100, 1, 0)
        LibTitle.Position = UDim2.new(0, 50, 0, 0)
        LibTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
        LibTitle.TextXAlignment = Enum.TextXAlignment.Left
        LibTitle.Font = Enum.Font.GothamBold
        LibTitle.BackgroundTransparency = 1

        local LibIcon = Instance.new("ImageLabel", TopBar)
        LibIcon.Size = UDim2.new(0, 30, 0, 30)
        LibIcon.Position = UDim2.new(0, 10, 0.5, -15)
        LibIcon.Image = GetIcon(Settings.Library.MainIcon)
        LibIcon.BackgroundTransparency = 1

        local Search = Instance.new("TextBox", MainFrame)
        Search.PlaceholderText = "Search..."
        Search.Size = UDim2.new(1, -20, 0, 30)
        Search.Position = UDim2.new(0, 10, 0, 55)
        Search.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        Search.TextColor3 = Color3.fromRGB(255, 255, 255)
        Round(Search, 6)

        -- Tab System
        local TabContainer = Instance.new("ScrollingFrame", MainFrame)
        TabContainer.Size = UDim2.new(1, -20, 1, -100)
        TabContainer.Position = UDim2.new(0, 10, 0, 95)
        TabContainer.ScrollBarThickness = Settings.Library.ScrollThickness
        TabContainer.BackgroundTransparency = 1
        TabContainer.CanvasSize = UDim2.new(0, 0, 0, 0) -- Tự động tăng
        
        local Layout = Instance.new("UIListLayout", TabContainer)
        Layout.Padding = UDim.new(0, 8)
        Layout.SortOrder = Enum.SortOrder.LayoutOrder

        local Tabs = {}
        function Tabs:CreateButton(text, icon, iconAlign, callback)
            local Btn = Instance.new("TextButton", TabContainer)
            Btn.Size = UDim2.new(1, -10, 0, 45)
            Btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
            Btn.Text = text
            Btn.TextColor3 = Color3.fromRGB(230, 230, 230)
            Btn.Font = Enum.Font.Gotham
            Round(Btn, 6)

            local B_Icon = Instance.new("ImageLabel", Btn)
            B_Icon.Size = UDim2.new(0, 20, 0, 20)
            B_Icon.Image = GetIcon(icon)
            B_Icon.BackgroundTransparency = 1
            
            if iconAlign == "Left" then
                B_Icon.Position = UDim2.new(0, 10, 0.5, -10)
            else
                B_Icon.Position = UDim2.new(1, -30, 0.5, -10)
            end

            Btn.MouseButton1Click:Connect(callback)
            TabContainer.CanvasSize = UDim2.new(0, 0, 0, Layout.AbsoluteContentSize.Y + 10)
        end
        return Tabs
    end

    -- Logic verify nút
    VerifyBtn.MouseButton1Click:Connect(function()
        if KeyInput.Text == CorrectKey then
            LoadMainLib()
        else
            KeyInput.Text = ""
            KeyInput.PlaceholderText = "Invalid Key!"
        end
    end)

    return LoadMainLib -- Trả về hàm load để sử dụng nếu cần
end

return Library
