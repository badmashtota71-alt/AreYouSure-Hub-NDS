-- AreYouSure Hub | Optimized for Delta
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "🔥 AreYouSure Hub | NDS Ultimate",
   LoadingTitle = "AreYouSure Hub",
   LoadingSubtitle = "by Sirius Menu",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "AreYouSure_NDS",
      FileName = "MainConfig"
   },
   KeySystem = false
})

-- TAB 1: DISASTER SURVIVAL (THE BIG LIST)
local SurvivalTab = Window:CreateTab("🛡️ Survival", 4483362458)

SurvivalTab:CreateButton({
   Name = "Acid Rain Umbrella (Auto-Follow)",
   Callback = function()
      local Shield = Instance.new("Part", workspace)
      Shield.Size = Vector3.new(20, 1, 20)
      Shield.Anchored = true
      Shield.Transparency = 0.6
      Shield.Color = Color3.fromRGB(85, 255, 127)
      game:GetService("RunService").Heartbeat:Connect(function()
         pcall(function()
            Shield.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 15, 0)
         end)
      end)
   end,
})

SurvivalTab:CreateButton({
   Name = "Water Walker (Flood/Tsunami)",
   Callback = function()
      local Plate = Instance.new("Part", workspace)
      Plate.Size = Vector3.new(2000, 1, 2000)
      Plate.Position = Vector3.new(0, 32, 0)
      Plate.Anchored = true
      Plate.Transparency = 0.7
      Rayfield:Notify({Title = "Water Walker", Content = "Platform spawned at safe flood height!"})
   end,
})

SurvivalTab:CreateButton({
   Name = "Remove Blizzard/Sandstorm Fog",
   Callback = function()
      game.Lighting.FogEnd = 100000
      for i,v in pairs(game.Lighting:GetChildren()) do
         if v:IsA("Sky") or v:IsA("Atmosphere") or v:IsA("Clouds") then v:Destroy() end
      end
   end,
})

-- TAB 2: AUTOMATION & FARMS
local FarmTab = Window:CreateTab("🤖 Auto-Farm", 4483362458)

FarmTab:CreateToggle({
   Name = "Auto-Win (Safe Sky TP)",
   CurrentValue = false,
   Callback = function(v)
      _G.AutoWin = v
      while _G.AutoWin do task.wait(0.1)
         pcall(function()
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-285, 220, 380)
         end)
      end
   end,
})

FarmTab:CreateButton({
   Name = "God Mode (Anti-Fall/Void)",
   Callback = function()
      if game.Players.LocalPlayer.Character:FindFirstChild("FallDamageScript") then
         game.Players.LocalPlayer.Character.FallDamageScript:Destroy()
      end
   end,
})

-- TAB 3: TROLLING (MASSIVE LIST)
local TrollTab = Window:CreateTab("😈 Trolling", 4483362458)

TrollTab:CreateButton({
   Name = "Fling All (Lobby)",
   Callback = function()
      loadstring(game:HttpGet("https://githubusercontent.com"))()
   end,
})

TrollTab:CreateButton({
   Name = "Delete All Buildings (Client)",
   Callback = function()
      workspace.Structure:Destroy()
   end,
})

TrollTab:CreateButton({
   Name = "Get BTools",
   Callback = function()
      Instance.new("HopperBin", game.Players.LocalPlayer.Backpack).BinType = 4
   end,
})

-- TAB 4: PLAYER MODS
local PlayerTab = Window:CreateTab("🏃 Player", 4483362458)

PlayerTab:CreateSlider({
   Name = "WalkSpeed",
   Range = {16, 500},
   Increment = 1,
   CurrentValue = 16,
   Callback = function(v) game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = v end,
})

PlayerTab:CreateSlider({
   Name = "JumpPower",
   Range = {50, 500},
   Increment = 1,
   CurrentValue = 50,
   Callback = function(v) game.Players.LocalPlayer.Character.Humanoid.JumpPower = v end,
})

PlayerTab:CreateButton({
   Name = "Infinite Jump",
   Callback = function()
      game:GetService("UserInputService").JumpRequest:Connect(function()
         game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState("Jumping")
      end)
   end,
})

-- TAB 5: SCRIPTS & HUBS
local HubTab = Window:CreateTab("📜 Hubs", 4483362458)

HubTab:CreateButton({
   Name = "Load Infinite Yield",
   Callback = function()
      loadstring(game:HttpGet('https://githubusercontent.com'))()
   end,
})

HubTab:CreateButton({
   Name = "Load Dark Dex V4",
   Callback = function()
      loadstring(game:HttpGet("https://githubusercontent.com"))()
   end,
})

Rayfield:LoadConfiguration()

