local Players = game:GetService("Players")
local Player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "FPSMenu"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 150, 0, 180)
frame.Position = UDim2.new(0.05, 0, 0.3, 0)
frame.BackgroundColor3 = Color3.fromRGB(35,35,35)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,30)
title.BackgroundTransparency = 1
title.Text = "FPS"
title.TextColor3 = Color3.new(1,1,1)
title.Parent = frame

local fpsList = {13, 25, 68, 100}

for i, fps in ipairs(fpsList) do
	local button = Instance.new("TextButton")
	button.Size = UDim2.new(0.9,0,0,30)
	button.Position = UDim2.new(0.05,0,0,(i*35))
	button.Text = fps.." FPS"
	button.Parent = frame

	button.MouseButton1Click:Connect(function()
		if setfpscap then
			setfpscap(fps)
		end
	end)
end
