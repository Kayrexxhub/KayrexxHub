-- [[ KayrexxHub Public v1.2 - Auto Server Hop ]] --
local p,r,v,i,ts=game.Players.LocalPlayer,game:GetService("ReplicatedStorage"),game:GetService("VirtualUser"),game:GetService("VirtualInputManager"),game:GetService("TeleportService")
repeat wait() pcall(function() r.Remotes.CommF_:InvokeServer("SetTeam","Pirates") end) until p.Team ~= nil
function hop() local s={} for _,v in pairs(game:GetService("HttpService"):JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100")).data) do if v.playing<v.maxPlayers and v.id~=game.JobId then table.insert(s,v.id) end end if #s>0 then ts:TeleportToPlaceInstance(game.PlaceId,s[math.random(1,#s)]) end end
_G.K=true spawn(function() while wait(.1) do if _G.K then pcall(function() v:CaptureController() v:ClickButton1(Vector2.new(851,158)) end) end end end)
spawn(function() while wait(.5) do if _G.K then local eFound=false for _,e in pairs(workspace.Enemies:GetChildren()) do if e:FindFirstChild("Humanoid") and e.Humanoid.Health>0 and (e.HumanoidRootPart.Position-p.Character.HumanoidRootPart.Position).Magnitude<75 then eFound=true i:SendKeyEvent(true,"Z",false,game) i:SendKeyEvent(true,"X",false,game) i:SendKeyEvent(true,"C",false,game) end end if not eFound then wait(10) hop() end end end end)
print("KayrexxHub: Global Server Hop Version Loaded!")
