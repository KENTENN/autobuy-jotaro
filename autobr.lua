local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local raidShop = ReplicatedStorage
    :WaitForChild("requests")
    :WaitForChild("character")
    :WaitForChild("raid_shop")

local running = true

-- ฟังก์ชันซื้อของ
local function buyItems()

    while running do

        raidShop:FireServer("Legendary Chest", "Jotaro Kujo")
        raidShop:FireServer("Lucky Arrow", "Jotaro Kujo")

        print("Bought items from raid shop")

        task.wait(30)

    end

end

-- เริ่มทำงานทันที
task.spawn(buyItems)

-- กดลูกศรลงเพื่อหยุด
UserInputService.InputBegan:Connect(function(input, gpe)

    if gpe then return end

    if input.KeyCode == Enum.KeyCode.Down then
        running = false
        print("Raid shop auto buy stopped")
    end

end)
