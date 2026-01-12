-- ======= SCRIPT RAW: AUTO RECOGER PIXELS + SPAM E =======

-- Referencias
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local RunService = game:GetService("RunService")

-- ===== PIXELS =====
local pixels = {
    { name = "Pixel 1", pos = Vector3.new(108, 2, -52) },
    { name = "Pixel 2", pos = Vector3.new(108, 6, 73) },
    { name = "Pixel 3", pos = Vector3.new(216, 2, 72) },
    { name = "Pixel 4", pos = Vector3.new(175, 2, -131) },
    { name = "Pixel 5", pos = Vector3.new(107, 6, -4) },
    { name = "Pixel 6", pos = Vector3.new(313, 31, -126) },
    { name = "Pixel 7", pos = Vector3.new(824, 69, -617) },
    { name = "Pixel 8", pos = Vector3.new(714, 151, 367) },
    { name = "Pixel 9", pos = Vector3.new(361, 6, 105) },
    { name = "Pixel 10", pos = Vector3.new(867, 72, -592) },
    { name = "Pixel 11", pos = Vector3.new(855, 42, -69) },
    { name = "Pixel 12", pos = Vector3.new(192, 27, -115) },
    { name = "Pixel 13", pos = Vector3.new(707, 155, 298) },
}

-- ===== SIMULACIÓN TECLA E =====
local VirtualInputManager = game:GetService("VirtualInputManager")
local spammingE = true

-- Función para spamear tecla E
spawn(function()
    while spammingE do
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
        wait(0.1)
    end
end)

-- ===== AUTO RECOGER PIXELS =====
spawn(function()
    for i, pixel in ipairs(pixels) do
        -- Teleport al pixel
        HumanoidRootPart.CFrame = CFrame.new(pixel.pos)
        -- Mensaje opcional
        print("Recolectando " .. pixel.name)
        -- Esperar 1 segundo antes del siguiente
        wait(1)
    end

    -- Detener spam de E al final
    spammingE = false
    print("¡Todos los pixels recolectados!")
end)
