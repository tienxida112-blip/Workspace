-- ts file was generated at discord.gg/25ms

local _LocalPlayer = game:GetService('Players').LocalPlayer

game:GetService('SoundService')

local _TweenService = game:GetService('TweenService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _ = _LocalPlayer.Character.Communicate
local _RunService = game:GetService('RunService')
local _Chat = game:GetService('Chat')
local _Hotbar = _LocalPlayer.PlayerGui.Hotbar.Backpack.Hotbar
local _Backpack = _LocalPlayer.Backpack
local _Replication = _ReplicatedStorage.Replication
local u9 = loadstring(game:HttpGet('https://raw.githubusercontent.com/IceMinisterq/Notification-Library/Main/Library.lua'))()
local u10 = loadstring(game:HttpGet('https://raw.githubusercontent.com/IdkRandomUsernameok/PublicAssets/refs/heads/main/Modules/FixCDN.lua'))()
local u11 = false

if loadstring(game:HttpGet('https://raw.githubusercontent.com/IdkRandomUsernameok/PublicAssets/refs/heads/main/Connections/832767.lua')) then
    function EnsureAssetDownloaded(p12, p13)
        local v14, _ = pcall(readfile, p12)

        if not v14 then
            u9:SendNotification('Warning', 'Downloading required asset...', 3)

            local v15 = u10(p13)
            local v16 = game:HttpGet(v15)

            writefile(p12, v16)
            u9:SendNotification('Success', 'Asset downloaded successfully.', 3)
        end
    end

    EnsureAssetDownloaded('MUI.mp3', 'https://cdn.discordapp.com/attachments/1048878667750703108/1378992293155045506/MUI.mp3')

    function FireSignal(p17)
        firesignal(_Replication.OnClientEvent, table.unpack({p17}))
    end
    function Bindable(_)
        local _BindableEvent = Instance.new('BindableEvent')
        local _ = _BindableEvent.Event

        return _BindableEvent
    end
    function GetNewCharacter()
        if not _LocalPlayer.Character then
            _LocalPlayer.CharacterAdded:Wait()
        end

        _LocalPlayer.Character:WaitForChild('HumanoidRootPart')

        return _LocalPlayer.Character
    end
    function Chat(p19)
        _Chat:Chat(GetNewCharacter().Head, p19)
    end

    local function u21(p20)
        GetNewCharacter().Communicate:FireServer(p20)
    end

    function PlayAnimation(p22)
        local v23 = GetNewCharacter()
        local _Animation = Instance.new('Animation')

        _Animation.AnimationId = 'rbxassetid://' .. p22
        _Animation.Parent = v23.Humanoid

        local v25 = v23.Humanoid:LoadAnimation(_Animation)

        v25:Play(0.2)

        return v25
    end
    function FireSound(p26, p27)
        local v28 = GetNewCharacter()
        local _Sound = Instance.new('Sound', v28.HumanoidRootPart)

        _Sound.SoundId = 'rbxassetid://' .. p27
        _Sound.Volume = p26

        task.delay(_Sound.TimeLength + 4, function()
            _Sound:Destroy()
        end)

        local v30 = _Sound

        _Sound.Play(v30)

        return _Sound
    end
    function CreateGroundCraterEffect(p31, p32)
        local _HumanoidRootPart = p31:FindFirstChild('HumanoidRootPart')

        if not _HumanoidRootPart then
            return warn('Missing HumanoidRootPart')
        end

        local _Position = _HumanoidRootPart.Position
        local v35 = Vector3.new(0, -1000, 0)
        local v36 = RaycastParams.new()

        v36.FilterDescendantsInstances = {p31}
        v36.FilterType = Enum.RaycastFilterType.Blacklist
        v36.IgnoreWater = true

        local v37 = Workspace:Raycast(_Position, v35, v36)

        if not v37 then
            return warn('Ground raycast failed')
        end

        local _Position2 = v37.Position
        local v39 = {
            Effect = 'Ground Crater',
            start = _Position2,
            ['end'] = _Position2 - _Position,
        }
        local v40, v41, v42 = pairs(p32 or {})

        while true do
            local v43

            v42, v43 = v40(v41, v42)

            if v42 == nil then
                break
            end

            v39[v42] = v43
        end

        firesignal(_Replication.OnClientEvent, table.unpack({v39}))
    end
    function CreateBV(p44, p45)
        local _BodyVelocity = Instance.new('BodyVelocity', p45 or nil)

        _BodyVelocity.Name = p44

        return _BodyVelocity
    end
    function CreateBP(p47, p48)
        local _BodyPosition = Instance.new('BodyPosition', p48 or nil)

        _BodyPosition.Name = p47

        return _BodyPosition
    end
    function Debris(p50, p51)
        if typeof(p50) ~= 'Instance' or typeof(p51) ~= 'number' then
            u9:SendNotification('Warning', '[Debris] Invalid Arguments', 3)
        else
            task.delay(p51, game.Destroy, p50)
        end
    end
    function AccessoryBind(p52, p53)
        local v54 = GetNewCharacter()
        local _Accessory = Instance.new('Accessory')

        if p52 ~= 'Emote' then
            _Accessory:Destroy()

            return false
        end

        _Accessory.Name = '#EmoteHolder_' .. math.random(1, 100000)
        _Accessory.Parent = v54

        _Accessory:SetAttribute('EmoteProperty', true)

        if p53 then
            Debris(_Accessory, p53)
        end

        return _Accessory
    end
    function SendMoveRequest(p56)
        if _Hotbar[p56].Base:FindFirstChild('Cooldown') then
            warn('Move on cooldown!')

            return false
        end

        local v57 = u21
        local v58 = {}
        local v59 = {
            Goal = 'Console Move',
            Tool = _Backpack:GetChildren()[p56],
        }

        v58[1] = v59

        v57(v58)

        return true
    end
    function Block(p60)
        local v61 = GetNewCharacter()

        if not v61:GetAttribute('RealBlock') then
            v61:SetAttribute('RealBlock', false)
        end
        if p60 then
            u21({
                Goal = 'KeyPress',
                Key = Enum.KeyCode.F,
            })

            return true
        else
            u21({
                Goal = 'KeyRelease',
                Key = Enum.KeyCode.F,
            })

            return true
        end
    end
    function WaitForAttribute(p62, p63, p64, p65, p66, p67)
        assert(typeof(p62) == 'Instance', 'First argument must be an Instance.')
        assert(typeof(p63) == 'string', 'Second argument must be a string.')

        if typeof(p64) ~= 'number' or not p64 then
            p64 = math.huge
        end

        local v68 = p65 == nil and true or p65
        local v69 = p67 == nil and true or p67
        local v70 = p62:GetAttribute(p63)

        if v70 ~= nil then
            if p66 then
                p66(v70)
            end

            return v70
        end
        if not v68 then
            return nil
        end
        if not v69 then
            return nil
        end

        local u71 = nil
        local u72 = false
        local v73 = os.clock()
        local v75 = p62:GetAttributeChangedSignal(p63):Connect(function()
            local v74 = p62:GetAttribute(p63)

            if v74 ~= nil then
                u71 = v74
                u72 = true
            end
        end)

        while not u72 and os.clock() - v73 < p64 do
            task.wait()
        end

        if v75 then
            v75:Disconnect()
        end

        u71 = p62:GetAttribute(p63)

        if u71 ~= nil and p66 then
            p66(u71)
        end

        return u71
    end
    function ReplaceAnimations(p76)
        GetNewCharacter():WaitForChild('Humanoid').AnimationPlayed:Connect(function(p77)
            local v78 = p76[p77.Animation.AnimationId]

            if v78 and (v78.Animation or v78.Kill) then
                if typeof(v78.Callback) == 'function' then
                    task.spawn(v78.Callback, p77)
                end

                p77:AdjustSpeed(0)

                if v78.Kill then
                    p77:Stop()

                    return
                end
                if not v78.UpdateToAnimation then
                    p77:Stop()
                end

                local u79 = PlayAnimation(v78.Animation)

                if v78.Speed then
                    u79:AdjustSpeed(v78.Speed)
                end
                if v78.Priority then
                    u79.Priority = v78.Priority
                end
                if v78.TimePosition then
                    u79.TimePosition = v78.TimePosition
                end
                if v78.StopOnLength then
                    task.delay(p77.Length, function()
                        p77:Stop()
                    end)
                end
                if v78.UpdateToAnimation then
                    p77.Stopped:Connect(function()
                        if u79.IsPlaying then
                            u79:Stop(0.2)
                        end
                    end)
                end
            end
        end)
    end
    function ChangeTool(p80, p81)
        FireSignal({
            To = p81,
            Type = 'ChangeText',
            Name = p80,
            Second = false,
        })
    end

    local u82 = GetNewCharacter()
    local u83 = nil

    u83 = hookmetamethod(game, '__namecall', function(p84, ...)
        local v85 = {...}
        local v86 = getnamecallmethod()

        if not checkcaller() and (v86 == 'FireServer' and (typeof(p84) == 'Instance' and p84.Name == 'Communicate')) then
            local v87 = v85[1]

            if typeof(v87) == 'table' then
                local _Goal = v87.Goal

                if _Goal == 'LeftClick' then
                    u11 = true
                elseif _Goal == 'KeyRelease' and v87.Key == Enum.UserInputType.MouseButton1 then
                    u11 = false
                end
                if _Goal == 'LeftClick' or _Goal == 'Console Move' then
                    task.spawn(function()
                        local v89 = GetNewCharacter()

                        WaitForAttribute(v89, 'RealBlock', 10)

                        if v89:GetAttribute('RealBlock') == true then
                            Block(false)
                        end
                    end)
                elseif _Goal == 'KeyPress' and v87.Dash then
                    task.spawn(function()
                        local v90 = GetNewCharacter()

                        WaitForAttribute(v90, 'RealBlock', 10)

                        if v90:GetAttribute('RealBlock') == true then
                            Block(false)
                        end
                    end)
                elseif _Goal == 'KeyRelease' and v87.Key == Enum.KeyCode.F then
                    task.spawn(function()
                        local v91 = GetNewCharacter()

                        WaitForAttribute(v91, 'RealBlock', 10)
                        v91:SetAttribute('RealBlock', false)

                        repeat
                            task.wait()
                            Block(true)
                        until v91:GetAttribute('RealBlock', true)
                    end)
                end
            end
        end

        return u83(p84, ...)
    end)

    local u92 = {
        'rbxassetid://4306994267',
        'rbxassetid://4306994664',
        'rbxassetid://4306994923',
        'rbxassetid://4306995205',
    }
    local u93 = {72555434288985, 91067294642442, 104124534923268}
    local u94 = {
        133094662049155,
        134711731729986,
        76963965406296,
        92546791251633,
        128188725134114,
        109088632860488,
        78339272602733,
        127015697036075,
    }

    function OnSpawn(_)
        u9:SendNotification('Info', 'MUI Loaded.', 3)

        local u95 = GetNewCharacter()

        if not u95:WaitForChild('HumanoidRootPart') then
            u95:FindFirstChild('HumanoidRootPart')
        end

        u95:WaitForChild('Humanoid')
        u95:WaitForChild('Torso')
        u95:WaitForChild('Right Arm')
        u95:SetAttribute('RealBlock', false)
        u95:SetAttribute('Character', 'Goku')
        task.spawn(function()
            for _ = 0, 10 do
                u95:SetAttribute('UltimateName', string.upper('LIMIT BURST'))
                task.wait(0.1)
            end
        end)
        ReplaceAnimations({
            ['rbxassetid://10470389827'] = {Kill = true},
            ['rbxassetid://10473655645'] = {Kill = true},
            ['rbxassetid://10473653782'] = {Kill = true},
            ['rbxassetid://10473655082'] = {Kill = true},
            ['rbxassetid://13380778193'] = {Kill = true},
        })
        u95:GetAttributeChangedSignal('Blocking'):Connect(function()
            task.wait()

            if u95:GetAttribute('Blocking', true) then
                u95:SetAttribute('RealBlock', true)
                u95:SetAttribute('Blocking', false)
            end
        end)

        repeat
            task.wait()
            Block(true)

            local v96 = u95
        until u95.GetAttribute(v96, 'RealBlock', true)

        WaitForAttribute(u95, 'Blocking', 10)

        local u97 = {}

        local function u100(p98)
            local v99 = p98 == 'LastM1Fire' and 0.8 or 0.4

            if u97[p98] then
                u97[p98]:Disconnect()

                u97[p98] = nil
            end

            u95:SetAttribute('RealBlock', false)

            u97[p98] = task.delay(v99, function()
                repeat
                    task.wait()
                    Block(true)
                until u95:GetAttribute('RealBlock', true)

                u97[p98] = nil
            end)
        end
        local function v102(p101)
            u95:GetAttributeChangedSignal(p101):Connect(function()
                u100(p101)
            end)
        end

        v102('LastM1Fire')
        v102('LastDashSwing')
        v102('LastSkill')
        v102('_LastDash')
        v102('LastDamage')

        local u103 = 0
        local u104 = nil
        local u105 = 1

        local function u106()
            if u104 and u104.IsPlaying then
                u104:Stop()
            end

            u104 = PlayAnimation(u94[u105])
            u105 = u105 + 1

            if u105 > #u94 then
                u105 = 1
            end

            FireSound(1, u93[math.random(1, #u93)])
        end

        local v107 = u95

        u95.GetAttributeChangedSignal(v107, 'BlockReact'):Connect(function()
            local v108 = u95
            local v109 = math.abs(v108:GetAttribute('BlockReact'))

            if u103 < v109 or math.abs(v109 - u103) > 1 then
                u106()
            end

            u103 = v109
        end)

        local _Emote = AccessoryBind('Emote')

        PlayAnimation('116187503451999')
        FireSignal({
            AnimSent = 116187503451999,
            Character = u95,
            SpecificModule = _ReplicatedStorage.Emotes.VFX,
            RealBind = _Emote,
            vfxName = 'Divine Form',
            Type = 'ReplicateEmoteVfx',
        })
        task.delay(7.21, function()
            if _Emote and _Emote.Parent and workspace.Live:FindFirstChild(tostring(u95)) then
                task.spawn(function()
                    local _Sound2 = Instance.new('Sound', u95)

                    _Sound2.SoundId = getcustomasset('MUI.mp3')
                    _Sound2.Volume = 0
                    _Sound2.Playing = true

                    _TweenService:Create(_Sound2, TweenInfo.new(2), {Volume = 1.5}):Play()
                end)

                local _Folder = _ReplicatedStorage.Emotes.VFX.VfxMods.Evolved.vfx.Folder
                local _Folder2 = Instance.new('Folder')

                _Folder2.Name = 'AuraHolder'

                local v114 = _Folder2

                _Folder2.SetAttribute(v114, 'DivineForm', true)

                local v115 = _Folder2

                _Folder2.SetAttribute(v115, 'LimAura', true)

                _Folder2.Parent = u95

                task.spawn(function()
                    local v116 = _Folder
                    local v117, v118, v119 = pairs(v116:GetChildren())

                    while true do
                        local v120

                        v119, v120 = v117(v118, v119)

                        if v119 == nil then
                            break
                        end
                        if v120:IsA('BasePart') then
                            local v121 = u95:FindFirstChild(v120.Name)

                            if v121 then
                                local v122 = v120:Clone()

                                v122:SetAttribute('LimAura', true)

                                v122.Transparency = 1
                                v122.Massless = true
                                v122.Name = tostring(math.random(1, 1000))

                                local _Weld = Instance.new('Weld')

                                _Weld.Part0 = v121
                                _Weld.Part1 = v122
                                _Weld.Parent = v122
                                v122.Parent = _Folder2

                                local v124, v125, v126 = pairs(v122:GetDescendants())

                                while true do
                                    local v127

                                    v126, v127 = v124(v125, v126)

                                    if v126 == nil then
                                        break
                                    end
                                    if v127:IsA('ParticleEmitter') or v127:IsA('Beam') then
                                        v127:SetAttribute('LimitedAura', true)
                                    end
                                end
                            end
                        end
                    end
                end)
            end
        end)
        u95.DescendantAdded:Connect(function(p128)
            if p128:IsA('Sound') and table.find(u92, p128.SoundId) then
                _RunService.Heartbeat:Wait()
                p128:Destroy()
            end
        end)
    end

    if _LocalPlayer.Character then
        task.spawn(function()
            OnSpawn(u82:GetAttribute('Character') or 'None')
        end)
    end

    _LocalPlayer.CharacterAdded:Connect(function(_)
        task.spawn(function()
            OnSpawn(u82:GetAttribute('Character') or 'None')
        end)
    end)
else
    u9:SendNotification('Error', 'Script has expired!', 3)
end
