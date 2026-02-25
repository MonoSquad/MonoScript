-- ПОЛНЫЙ ЦИКЛ: ПОКУПКА → ОБХОД МОСТА → ОБХОД → ПРОДАЖА → ОБХОД → ОБХОД СПАВНА → ОТМЫВ → ПОВТОР
local v0=game.Players.LocalPlayer;local v1=workspace.CurrentCamera;local v2=game:GetService("TweenService");local v3=game:GetService("RunService");local v4=Instance.new("ScreenGui",game.CoreGui);v4.Name="DiegoArchitect";local v6=Instance.new("Frame",v4);v6.Name="MainFrame";v6.BackgroundColor3=Color3.fromRGB(10,10,11);v6.Position=UDim2.new(0.5, -100,0.5, -150);v6.Size=UDim2.new(0,200,0,300);v6.Active=true;v6.Draggable=true;v6.ClipsDescendants=true;
v6.BackgroundTransparency = 0.3
Instance.new("UICorner",v6).CornerRadius=UDim.new(0,15);

local v15=Instance.new("TextButton",v4);v15.Visible=false;v15.BackgroundColor3=Color3.fromRGB(10,10,11);v15.Position=UDim2.new(0.5, -20,0, -50);v15.Size=UDim2.new(0,40,0,40);v15.Text="D";v15.Font=Enum.Font.GothamBold;v15.TextColor3=Color3.fromRGB(255,255,255);v15.TextSize=18;Instance.new("UICorner",v15).CornerRadius=UDim.new(1,0);local v26=Instance.new("TextLabel",v6);
v26.Text="SOLO MONO\nFunPay mono script";
v26.Font=Enum.Font.GothamBold;
v26.TextColor3=Color3.fromRGB(255,255,255);
v26.TextSize=12;
v26.Position=UDim2.new(0,20,0,10);
v26.Size=UDim2.new(0,160,0,35);
v26.BackgroundTransparency=1;

local v34=false;local function v35() v34= not v34;if v34 then v6:TweenPosition(UDim2.new(0.5, -100,1.5,0),"In","Back",0.4,true);task.wait(0.4);v6.Visible=false;v15.Visible=true;v15.Position=UDim2.new(0.5, -20,1, -50);v15:TweenPosition(UDim2.new(0.5, -20,0.5, -20),"Out","Back",0.5,true);else v15:TweenPosition(UDim2.new(0.5, -20,1.5,0),"In","Back",0.3,true);task.wait(0.3);v15.Visible=false;v6.Visible=true;v6:TweenPosition(UDim2.new(0.5, -100,0.5, -150),"Out","Back",0.5,true);end end;local v36=Instance.new("TextButton",v6);v36.Text="-";v36.BackgroundTransparency=1;v36.Position=UDim2.new(1, -35,0,10);v36.Size=UDim2.new(0,25,0,25);v36.TextColor3=Color3.fromRGB(150,150,150);v36.Font=Enum.Font.GothamBold;v36.TextSize=20;v36.MouseButton1Click:Connect(v35);v15.MouseButton1Click:Connect(v35);

-- ===== ИНТЕРФЕЙС =====
local v44=Instance.new("TextLabel",v6)
v44.Size=UDim2.new(1, -20,0,20)
v44.Position=UDim2.new(0,10,0,50)
v44.BackgroundTransparency=1
v44.Text="STANDBY"
v44.TextColor3=Color3.fromRGB(255, 105, 180)
v44.Font=Enum.Font.GothamMedium
v44.TextSize=10
v44.TextXAlignment=Enum.TextXAlignment.Left
v44.Parent=v6

local coordLabel = Instance.new("TextLabel",v6)
coordLabel.Size=UDim2.new(1, -20,0,35)
coordLabel.Position=UDim2.new(0,10,0,75)
coordLabel.BackgroundColor3=Color3.fromRGB(20,20,20)
coordLabel.TextColor3=Color3.fromRGB(255,255,255)
coordLabel.Font=Enum.Font.GothamMedium
coordLabel.TextSize=10
coordLabel.TextWrapped=true
coordLabel.Text="X: 0.0 | Y: 0.0 | Z: 0.0"

local itemsLabel = Instance.new("TextLabel",v6)
itemsLabel.Size=UDim2.new(1, -20,0,35)
itemsLabel.Position=UDim2.new(0,10,0,115)
itemsLabel.BackgroundColor3=Color3.fromRGB(20,20,20)
itemsLabel.TextColor3=Color3.fromRGB(255,255,255)
itemsLabel.Font=Enum.Font.GothamMedium
itemsLabel.TextSize=10
itemsLabel.TextWrapped=true
itemsLabel.Text="Watch:0/3 Bag:0/3 Sars:0/4"

local statusLabel = Instance.new("TextLabel",v6)
statusLabel.Size=UDim2.new(1, -20,0,30)
statusLabel.Position=UDim2.new(0,10,0,155)
statusLabel.BackgroundColor3=Color3.fromRGB(20,20,20)
statusLabel.TextColor3=Color3.fromRGB(255, 105, 180)
statusLabel.Font=Enum.Font.GothamMedium
statusLabel.TextSize=10
statusLabel.TextWrapped=true
statusLabel.Text="СТАТУС: ОЖИДАНИЕ"

-- ===== РОЗОВАЯ КНОПКА =====
local v55=Instance.new("TextButton",v6)
v55.BackgroundColor3=Color3.fromRGB(255, 105, 180)
v55.Position=UDim2.new(0,20,0,190)
v55.Size=UDim2.new(0,160,0,30)
v55.Text="MONO FARM"
v55.TextColor3=Color3.fromRGB(10,10,10)
v55.Font=Enum.Font.GothamBold
v55.TextSize=13
Instance.new("UICorner",v55).CornerRadius=UDim.new(0,4)
v55.Parent=v6

v3.RenderStepped:Connect(function()
    if v0.Character and v0.Character:FindFirstChild("HumanoidRootPart") then
        local pos = v0.Character.HumanoidRootPart.Position
        coordLabel.Text = string.format("X: %.1f | Y: %.1f | Z: %.1f", pos.X, pos.Y, pos.Z)
    end
end)

local v72=false;

-- ===== NOCLIP =====
local noclipEnabled = false
local characterParts = {}
local noclipConnection = nil

local function getCharacterParts(character)
    local parts = {}
    if not character then return parts end
    for _, v in ipairs(character:GetDescendants()) do
        if v:IsA("BasePart") then
            table.insert(parts, v)
        end
    end
    return parts
end

local function updateCharacterParts()
    local character = v0.Character
    characterParts = character and getCharacterParts(character) or {}
end

local function setNoclip(state)
    if state == noclipEnabled then return end
    noclipEnabled = state
    
    if not noclipEnabled then
        local character = v0.Character
        if character then
            for _, part in ipairs(characterParts) do
                pcall(function() part.CanCollide = true end)
            end
        end
        characterParts = {}
        if noclipConnection then
            noclipConnection:Disconnect()
            noclipConnection = nil
        end
    else
        updateCharacterParts()
        if not noclipConnection then
            noclipConnection = v3.Stepped:Connect(function()
                if not noclipEnabled then return end
                if #characterParts == 0 and v0.Character then 
                    updateCharacterParts() 
                end
                for _, part in ipairs(characterParts) do
                    if part and part.Parent then
                        pcall(function() part.CanCollide = false end)
                    end
                end
            end)
        end
    end
end

v0.CharacterAdded:Connect(function()
    if noclipEnabled then
        task.wait(0.5)
        updateCharacterParts()
    end
end)

-- ===== ДВИЖЕНИЕ =====
local isMoving = false

local function moveTo(targetCF)
    if isMoving then return end
    isMoving = true
    
    local character = v0.Character
    local rootPart = character and character:FindFirstChild("HumanoidRootPart")
    if not rootPart then isMoving = false return end
    
    setNoclip(true)
    
    local targetPos = targetCF * CFrame.new(0, 0.5, 0)
    local connection = v3.Stepped:Connect(function()
        if character and noclipEnabled then
            for _, v in pairs(character:GetDescendants()) do
                if v:IsA("BasePart") then
                    v.CanCollide = false
                end
            end
        end
        if rootPart and noclipEnabled then
            rootPart.Velocity = Vector3.zero
        end
    end)
    
    while (rootPart.Position - targetPos.Position).Magnitude > 0.5 and v72 do
        if not v72 then break end
        local dt = v3.Heartbeat:Wait()
        local dist = (targetPos.Position - rootPart.Position).Magnitude
        local speed = 78
        v44.Text = "MOVING: " .. math.floor(dist) .. " STUDS"
        rootPart.CFrame = CFrame.new(rootPart.Position + ((targetPos.Position - rootPart.Position).Unit * speed * dt), targetPos.Position)
    end
    
    connection:Disconnect()
    if v72 then
        rootPart.CFrame = targetPos
    end
    
    task.wait(0.1)
    setNoclip(false)
    isMoving = false
end

-- ===== ФУНКЦИИ =====
local function countItems(itemName)
    local count = 0
    if v0.Character and v0.Character:FindFirstChild(itemName) then
        count = count + 1
    end
    for _, item in pairs(v0.Backpack:GetChildren()) do
        if item.Name == itemName then
            count = count + 1
        end
    end
    return count
end

local function updateItemsDisplay()
    local watch = countItems("Fake Watch")
    local bag = countItems("Fake Designer Bag")
    local sars = countItems("Sarsaparilla")
    itemsLabel.Text = string.format("Watch:%d/%d Bag:%d/%d Sars:%d/%d", watch, 3, bag, 3, sars, 4)
end

local function equipItem(itemName)
    for _, item in pairs(v0.Backpack:GetChildren()) do
        if item.Name == itemName then
            v0.Character.Humanoid:EquipTool(item)
            v44.Text = "В РУКЕ: " .. itemName
            task.wait(0.5)
            return true
        end
    end
    return false
end

local function buyItem(item)
    v44.Text = "ИДУ К ПОКУПКЕ: " .. item.Name
    statusLabel.Text = "ПОКУПКА: " .. item.Name
    moveTo(item.CF)
    
    if not v72 then return false end
    
    local prompt = item.Prompt()
    if prompt then
        prompt.HoldDuration = 0
        fireproximityprompt(prompt)
        v44.Text = "КУПЛЕНО: " .. item.Name
        statusLabel.Text = "КУПЛЕНО: " .. item.Name
        updateItemsDisplay()
        task.wait(1)
        return true
    end
    return false
end

-- ===== ТОЧКИ ОБХОДА =====
local bridgeBypass = CFrame.new(445, 30, -64)
local regularBypass = CFrame.new(3173, 3, -77)
local spawnBypass = CFrame.new(-1912, 3, -49)

-- ===== ФУНКЦИЯ ПРОДАЖИ =====
local function sellGoods()
    v44.Text = "ОБХОД МОСТА"
    statusLabel.Text = "ОБХОД МОСТА"
    moveTo(bridgeBypass)
    
    if not v72 then return end
    
    v44.Text = "ОБХОД 1"
    statusLabel.Text = "ОБХОД К ПРОДАЖЕ"
    moveTo(regularBypass)
    
    if not v72 then return end
    
    v44.Text = "ИДУ ПРОДАВАТЬ"
    statusLabel.Text = "ПРОДАЖА"
    moveTo(CFrame.new(3157.63, 3.29, -182.58))
    
    if not v72 then return end
    
    local sellPrompt = workspace.Smuggling.Sell:FindFirstChild("SellSmugglePrompt", true)
    if sellPrompt and sellPrompt:IsA("ProximityPrompt") then
        sellPrompt.HoldDuration = 0
        fireproximityprompt(sellPrompt)
        v44.Text = "ПРОДАНО"
        statusLabel.Text = "ПОЛУЧЕН BRIEFCASE"
        updateItemsDisplay()
        task.wait(1)
    end
end

-- ===== ФУНКЦИЯ ОТМЫВА =====
local function launderMoney()
    v44.Text = "ОБХОД 2"
    statusLabel.Text = "ОБХОД К ОТМЫВУ"
    moveTo(regularBypass)
    
    if not v72 then return end
    
    v44.Text = "ОБХОД СПАВНА"
    statusLabel.Text = "ОБХОД СПАВНА"
    moveTo(spawnBypass)
    
    if not v72 then return end
    
    v44.Text = "ИДУ К СТИРАЛКЕ"
    statusLabel.Text = "ОТМЫВАНИЕ"
    moveTo(CFrame.new(-1818, 3.6, -7.6))
    
    if not v72 then return end
    
    equipItem("Briefcase")
    
    if not v72 then return end
    
    for _, laundry in pairs(workspace.Smuggling.Laundering:GetChildren()) do
        local prompt = laundry:FindFirstChild("LaundryPrompt", true)
        if prompt and prompt:IsA("ProximityPrompt") then
            prompt.HoldDuration = 0
            fireproximityprompt(prompt)
            v44.Text = "ОТМЫВАЮ"
            statusLabel.Text = "ДЕНЬГИ ОТМЫТЫ"
            task.wait(2)
        end
    end
    updateItemsDisplay()
end

-- ===== ДАННЫЕ =====
local contrabandData = {
    {
        Name = "Fake Watch",
        CF = CFrame.new(-1843.7, 3.29, -0.07),
        Max = 3,
        Prompt = function() 
            return workspace.Smuggling.Items["Fake Watch"].Main.PromptAtt.BasePurchasePrompt 
        end
    },
    {
        Name = "Fake Designer Bag",
        CF = CFrame.new(-1831.06, 3.29, -0.28),
        Max = 3,
        Prompt = function() 
            return workspace.Smuggling.Items["Fake Designer Bag"].Main.PromptAtt.BasePurchasePrompt 
        end
    },
    {
        Name = "Sarsaparilla",
        CF = CFrame.new(-1839.89, 3.29, -0.23),
        Max = 4,
        Prompt = function() 
            return workspace.Smuggling.Items.Sarsaparilla.Main.PromptAtt.BasePurchasePrompt 
        end
    }
}

-- ===== ОСНОВНОЙ ЦИКЛ =====
v55.MouseButton1Click:Connect(function() 
    v72 = not v72
    v55.Text = (v72 and "STOP MONO FARM") or "MONO FARM"
    
    if not v72 then
        setNoclip(false)
        v44.Text = "STANDBY"
        statusLabel.Text = "ОСТАНОВЛЕНО"
    end
    
    if v72 then
        statusLabel.Text = "РАБОТАЮ"
        task.spawn(function()
            while v72 do
                for _, item in ipairs(contrabandData) do
                    if not v72 then break end
                    
                    local count = countItems(item.Name)
                    
                    while count < item.Max and v72 do
                        if not v72 then break end
                        buyItem(item)
                        count = countItems(item.Name)
                        task.wait(0.5)
                    end
                end
                
                if not v72 then break end
                sellGoods()
                if not v72 then break end
                launderMoney()
                task.wait(0.5)
            end
        end)
    end
end)

print("✅ РОЗОВАЯ КНОПКА | 4 ОБХОДА | ГОТОВО")
