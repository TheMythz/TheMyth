getgenv().AutoFarmConfig = {
    TargetPlotID = 1,
    StandPosition = Vector3.new(510.1147766113281, 145.35540771484375, -99.25862121582031),
    ActionPosition = Vector3.new(510.1147766113281, 145.35540771484375, -99.25862121582031),
    FlySpeed = 20, WaterInterval = 17
}
loadstring(game:HttpGet("https://github.com/kyutinz2006-cloud/ZenZyXHub/raw/refs/heads/main/AutoTools.lua"))()
repeat task.wait() until game:IsLoaded()

local VIM, RS = game:GetService("VirtualInputManager"), game:GetService("ReplicatedStorage")
getgenv().autoPressKey, getgenv().autoHarvest, getgenv().clearClientPlants = true, true, true

-- ตั้งเวลาหยุด (50 วินาที)
task.delay(50, function()
    getgenv().autoPressKey, getgenv().autoHarvest, getgenv().clearClientPlants = false, false, false
    print("หยุดการทำงานทั้งหมดแล้ว (ครบ 50 วิ)")
end)

-- กดปุ่ม K อัตโนมัติ
task.spawn(function()
    while getgenv().autoPressKey do
        VIM:SendKeyEvent(true, Enum.KeyCode.K, false, game) task.wait(0.1)
        VIM:SendKeyEvent(false, Enum.KeyCode.K, false, game) task.wait(1)
    end
end)

-- เก็บเกี่ยวอัตโนมัติ
task.spawn(function()
    local Harvest = RS:WaitForChild("Remotes", 10):WaitForChild("HarvestCrop", 10)
    while getgenv().autoHarvest and Harvest do
        local gardens = workspace:FindFirstChild("Gardens")
        if gardens then
            for _, plot in pairs(gardens:GetChildren()) do
                local plants = plot:FindFirstChild("Plants")
                if plants then
                    for _, plant in pairs(plants:GetChildren()) do
                        if plant:GetAttribute("IsMature") then Harvest:FireServer(plant) task.wait(0.05) end
                    end
                end
            end
        end
        task.wait(0.5)
    end
end)

-- ล้างข้อมูลต้นไม้ฝั่ง Client (ทุก 10 วินาที)
task.spawn(function()
    while getgenv().clearClientPlants do task.wait(10)
        local gardens = workspace:FindFirstChild("Gardens")
        if gardens then
            for _, plot in pairs(gardens:GetChildren()) do
                local plants = plot:FindFirstChild("Plants")
                if plants then plants:ClearAllChildren() end
            end
        end
    end
end)
