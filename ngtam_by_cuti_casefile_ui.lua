-- NGTAM BY CUTI | CASE FILE UI
-- Visual-only Roblox LocalScript. No exploit, automation, or remote loader.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("NgTamByCutiCaseFile")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "NgTamByCutiCaseFile"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 900
gui.Parent = playerGui

local C = {
    bg = Color3.fromRGB(10, 10, 13),
    panel = Color3.fromRGB(20, 20, 25),
    panel2 = Color3.fromRGB(27, 27, 33),
    pink = Color3.fromRGB(244, 92, 174),
    pinkSoft = Color3.fromRGB(110, 55, 83),
    white = Color3.fromRGB(242, 242, 245),
    grey = Color3.fromRGB(157, 157, 166),
    dim = Color3.fromRGB(90, 90, 100),
}

local function make(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local function corner(obj, radius)
    make("UICorner", {CornerRadius = UDim.new(0, radius or 10)}, obj)
end

local function stroke(obj, color, thickness, transparency)
    return make("UIStroke", {
        Color = color or C.pink,
        Thickness = thickness or 1,
        Transparency = transparency or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, obj)
end

local function label(parent, text, size, pos, font, color)
    return make("TextLabel", {
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or C.white,
        Font = font or Enum.Font.GothamMedium,
        TextSize = size or 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Position = pos or UDim2.new(),
        Size = UDim2.new(1, 0, 0, 24),
    }, parent)
end

local panel = make("Frame", {
    Name = "CaseFilePanel",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.52),
    Size = UDim2.fromOffset(680, 440),
    BackgroundColor3 = C.bg,
    BackgroundTransparency = 0.12,
    BorderSizePixel = 0,
}, gui)
corner(panel, 16)
stroke(panel, C.pink, 2, 0.08)

local innerLine = make("Frame", {
    BackgroundColor3 = C.pink,
    BackgroundTransparency = 0.45,
    BorderSizePixel = 0,
    Position = UDim2.fromOffset(18, 65),
    Size = UDim2.new(1, -36, 0, 1),
}, panel)

-- Header / draggable title bar
local header = make("Frame", {
    Name = "Header",
    BackgroundColor3 = Color3.fromRGB(15, 15, 19),
    BackgroundTransparency = 0.08,
    BorderSizePixel = 0,
    Size = UDim2.new(1, 0, 0, 65),
}, panel)
corner(header, 14)

local logo = make("Frame", {
    BackgroundColor3 = Color3.fromRGB(8, 8, 10),
    BorderSizePixel = 0,
    Position = UDim2.fromOffset(16, 10),
    Size = UDim2.fromOffset(44, 44),
}, header)
corner(logo, 9)
stroke(logo, C.pink, 1.5, 0.12)
local n = label(logo, "N", 25, UDim2.new(), Enum.Font.GothamBlack, C.white)
n.TextXAlignment = Enum.TextXAlignment.Center
n.Size = UDim2.fromScale(1, 1)

label(header, "NGTAM BY CUTI", 17, UDim2.fromOffset(73, 10), Enum.Font.GothamBlack, C.white)
label(header, "CASE FILE  /  2407-66  /  CLASSIFIED UI", 9, UDim2.fromOffset(74, 34), Enum.Font.Code, C.grey)

local close = make("TextButton", {
    Name = "CloseButton", Text = "×", Font = Enum.Font.GothamBold, TextSize = 25,
    TextColor3 = C.white, BackgroundColor3 = Color3.fromRGB(55, 25, 40),
    BorderSizePixel = 0, Size = UDim2.fromOffset(34, 34),
    Position = UDim2.new(1, -48, 0, 15), AutoButtonColor = false,
}, header)
corner(close, 8)
stroke(close, C.pink, 1, 0.25)

local minimize = make("TextButton", {
    Name = "MinimizeButton", Text = "—", Font = Enum.Font.GothamBold, TextSize = 18,
    TextColor3 = C.white, BackgroundColor3 = C.panel2,
    BorderSizePixel = 0, Size = UDim2.fromOffset(34, 34),
    Position = UDim2.new(1, -88, 0, 15), AutoButtonColor = false,
}, header)
corner(minimize, 8)
stroke(minimize, C.dim, 1, 0.35)

-- Left information column
local left = make("Frame", {
    BackgroundColor3 = C.panel,
    BackgroundTransparency = 0.12,
    BorderSizePixel = 0,
    Position = UDim2.fromOffset(18, 82),
    Size = UDim2.fromOffset(205, 337),
}, panel)
corner(left, 12)
stroke(left, C.dim, 1, 0.55)

local stamp = make("Frame", {
    BackgroundColor3 = Color3.fromRGB(35, 25, 32),
    BorderSizePixel = 0,
    Position = UDim2.fromOffset(13, 14),
    Size = UDim2.fromOffset(179, 42),
}, left)
corner(stamp, 6)
stroke(stamp, C.pink, 1, 0.2)
local stampText = label(stamp, "HỒ SƠ  •  NỘI BỘ", 12, UDim2.new(), Enum.Font.GothamBold, C.pink)
stampText.TextXAlignment = Enum.TextXAlignment.Center
stampText.Size = UDim2.fromScale(1, 1)

label(left, "MÃ HỒ SƠ", 9, UDim2.fromOffset(14, 75), Enum.Font.Code, C.grey)
label(left, "2407-66", 20, UDim2.fromOffset(14, 91), Enum.Font.GothamBlack, C.white)
label(left, "TRẠNG THÁI", 9, UDim2.fromOffset(14, 133), Enum.Font.Code, C.grey)
label(left, "GIAO DIỆN SẴN SÀNG", 11, UDim2.fromOffset(14, 149), Enum.Font.GothamBold, C.pink)

local divider = make("Frame", {
    BackgroundColor3 = C.dim, BackgroundTransparency = 0.55,
    BorderSizePixel = 0, Position = UDim2.fromOffset(14, 184),
    Size = UDim2.new(1, -28, 0, 1),
}, left)
label(left, "GHI CHÚ", 9, UDim2.fromOffset(14, 198), Enum.Font.Code, C.grey)
local note = label(left, "Bảng điều khiển minh họa\nPhong cách hồ sơ đơn sắc\nViền nhấn hồng neon", 11, UDim2.fromOffset(14, 217), Enum.Font.Gotham, C.white)
note.Size = UDim2.new(1, -26, 0, 65)
note.TextYAlignment = Enum.TextYAlignment.Top
note.TextWrapped = true

-- Right-side function cards (visual placeholders)
local right = make("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(240, 82),
    Size = UDim2.new(1, -258, 1, -100),
}, panel)

label(right, "DANH SÁCH CHỨC NĂNG", 12, UDim2.fromOffset(2, 0), Enum.Font.GothamBold, C.white)
label(right, "CHỌN MỘT MỤC ĐỂ XEM", 8, UDim2.new(1, -160, 0, 2), Enum.Font.Code, C.grey).TextXAlignment = Enum.TextXAlignment.Right

local items = {
    {"01", "TRẠNG THÁI", "Thông tin giao diện và phiên hiện tại", "◉"},
    {"02", "CÀI ĐẶT", "Tùy chỉnh hiển thị và bố cục", "⚙"},
    {"03", "THÔNG TIN", "Thông tin phiên bản và hồ sơ", "▤"},
    {"04", "GIAO DIỆN", "Tùy chọn màu sắc và kích thước", "◈"},
    {"05", "HỖ TRỢ", "Thông tin trợ giúp", "?"},
}

local selectedCard
for i, data in ipairs(items) do
    local y = 31 + (i - 1) * 57
    local card = make("TextButton", {
        Name = "Card_" .. data[1],
        Text = "",
        AutoButtonColor = false,
        BackgroundColor3 = C.panel2,
        BackgroundTransparency = 0.12,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, y),
        Size = UDim2.new(1, 0, 0, 49),
    }, right)
    corner(card, 9)
    local cardStroke = stroke(card, C.dim, 1, 0.5)

    local iconBox = make("Frame", {
        BackgroundColor3 = Color3.fromRGB(42, 32, 42),
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(8, 7),
        Size = UDim2.fromOffset(35, 35),
    }, card)
    corner(iconBox, 8)
    local icon = label(iconBox, data[4], 17, UDim2.new(), Enum.Font.GothamBold, C.pink)
    icon.TextXAlignment = Enum.TextXAlignment.Center
    icon.Size = UDim2.fromScale(1, 1)

    label(card, data[2], 11, UDim2.fromOffset(53, 5), Enum.Font.GothamBold, C.white)
    label(card, data[3], 9, UDim2.fromOffset(53, 24), Enum.Font.Gotham, C.grey)
    local number = label(card, data[1], 10, UDim2.new(1, -34, 0, 12), Enum.Font.Code, C.grey)
    number.TextXAlignment = Enum.TextXAlignment.Center
    number.Size = UDim2.fromOffset(25, 24)

    card.MouseButton1Click:Connect(function()
        if selectedCard then
            selectedCard.BackgroundColor3 = C.panel2
            selectedCard.UIStroke.Color = C.dim
        end
        selectedCard = card
        card.BackgroundColor3 = Color3.fromRGB(47, 30, 43)
        cardStroke.Color = C.pink
        cardStroke.Transparency = 0.12
    end)
end

local footer = label(panel, "NGTAM BY CUTI  •  CASE FILE INTERFACE", 8,
    UDim2.new(0, 20, 1, -21), Enum.Font.Code, C.dim)
footer.Size = UDim2.new(1, -40, 0, 12)

-- Drag window by its header
local dragging, dragInput, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = panel.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        panel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local minimized = false
minimize.Activated:Connect(function()
    minimized = not minimized
    left.Visible = not minimized
    right.Visible = not minimized
    innerLine.Visible = not minimized
    footer.Visible = not minimized
    TweenService:Create(panel, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = minimized and UDim2.fromOffset(330, 65) or UDim2.fromOffset(680, 440)
    }):Play()
    minimize.Text = minimized and "+" or "—"
end)

close.Activated:Connect(function()
    gui:Destroy()
end)
