-- =====================================================
-- FADED HUB - OPTIMIZE + ANTI LAG (UNIFICADO)
-- =====================================================

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer

-- =====================================================
-- 1. OTIMIZAÇÕES (FPS BOOST)
-- =====================================================

-- Função para remover animações de outros jogadores
local function removeAnimations()
    -- Remove animators de outros jogadores e objetos
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Animator") then
            local model = obj:FindFirstAncestorOfClass("Model")
            if model and model ~= LocalPlayer.Character then
                for _, track in ipairs(obj:GetPlayingAnimationTracks()) do
                    pcall(function() track:Stop(0) end)
                end
            end
        end
    end
end

-- Função para destruir acessórios (menos os do próprio player)
local function destroyAccessories()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if (obj:IsA("Accessory") or obj:IsA("MeshPartAccessory")) then
            if LocalPlayer.Character and obj:IsDescendantOf(LocalPlayer.Character) then
                -- Pula os acessórios do próprio player
            else
                pcall(function() obj:Destroy() end)
            end
        end
    end
end

-- Função para desativar partículas e efeitos
local function disableParticles()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") then
            pcall(function() obj.Enabled = false end)
        end
    end
end

-- Função para desativar efeitos de iluminação
local function disableLightingEffects()
    for _, e in ipairs(Lighting:GetChildren()) do
        if e:IsA("PostEffect") or e:IsA("BlurEffect") or e:IsA("BloomEffect") or 
           e:IsA("SunRaysEffect") or e:IsA("DepthOfFieldEffect") or e:IsA("ColorCorrectionEffect") or e:IsA("Atmosphere") then
            pcall(function() e.Enabled = false end)
        end
    end
end

-- Função para remover texturas e decals desnecessários
local function removeTextures()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Decal") or obj:IsA("Texture") then
            pcall(function() obj:Destroy() end)
        end
    end
end

-- Função para remover Meshes de ferramentas (menos as do player)
local function removeToolMeshes()
    for _, tool in ipairs(workspace:GetDescendants()) do
        if tool:IsA("Tool") and not tool:IsDescendantOf(LocalPlayer.Character) then
            local handle = tool:FindFirstChild("Handle")
            if handle then
                for _, d in ipairs(handle:GetDescendants()) do
                    if d:IsA("Mesh") or d:IsA("SpecialMesh") or d:IsA("MeshPart") then
                        pcall(function() d:Destroy() end)
                    end
                end
            end
        end
    end
end

-- =====================================================
-- 2. ANTI LAG (DESTRUIÇÃO AGRESSIVA)
-- =====================================================

-- Função para DESTRUIR efeitos (mais agressivo que só desativar)
local function destroyEffects()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj.Name:sub(1, 3) ~= "FH_" then
            if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Trail") or 
               obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") or obj:IsA("Explosion") then
                pcall(function() obj:Destroy() end)
            end
        end
    end
end

-- =====================================================
-- 3. FUNÇÃO PRINCIPAL PARA ATIVAR TUDO
-- =====================================================

local function enableOptimizeAndAntiLag()
    print("[FADED] Ativando Optimize + Anti Lag...")
    
    -- ===== OTIMIZAÇÕES =====
    
    -- 1. Qualidade Gráfica Mínima
    pcall(function() 
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 
    end)
    
    -- 2. Iluminação
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 1e9
        Lighting.FogStart = 0
        Lighting.Brightness = 1
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
        Lighting.Ambient = Color3.fromRGB(180, 180, 180)
    end)
    
    -- 3. Desativar Partículas
    pcall(disableParticles)
    
    -- 4. Desativar Efeitos de Iluminação
    pcall(disableLightingEffects)
    
    -- 5. Remover Texturas
    pcall(removeTextures)
    
    -- 6. Remover Acessórios (de outros players)
    pcall(destroyAccessories)
    
    -- 7. Remover Animações (de outros)
    pcall(removeAnimations)
    
    -- 8. Remover Meshes de Ferramentas
    pcall(removeToolMeshes)
    
    -- ===== ANTI LAG =====
    
    -- 9. Destruir Efeitos (agressivo)
    pcall(destroyEffects)
    
    -- 10. Forçar remoção de materiais reflexivos
    pcall(function()
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") then
                if obj.Material == Enum.Material.Glass or obj.Material == Enum.Material.Water then
                    pcall(function() obj.Material = Enum.Material.SmoothPlastic end)
                end
                pcall(function() 
                    obj.Reflectance = 0 
                    obj.CastShadow = false 
                end)
            end
        end
    end)
    
    -- ===== CONEXÕES PARA MANTER =====
    
    -- 11. Monitorar novos objetos para aplicar otimizações
    local connection = workspace.DescendantAdded:Connect(function(obj)
        -- Anti Lag: Destruir novos efeitos
        if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Trail") or 
           obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") or obj:IsA("Explosion") then
            pcall(function() obj:Destroy() end)
        end
        
        -- Optimize: Desativar partículas
        if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") then
            pcall(function() obj.Enabled = false end)
        end
        
        -- Optimize: Remover acessórios de outros
        if obj:IsA("Accessory") or obj:IsA("MeshPartAccessory") then
            if not obj:IsDescendantOf(LocalPlayer.Character) then
                pcall(function() obj:Destroy() end)
            end
        end
        
        -- Optimize: Remover texturas
        if obj:IsA("Decal") or obj:IsA("Texture") then
            pcall(function() obj:Destroy() end)
        end
        
        -- Optimize: Remover meshes de ferramentas
        if obj:IsA("Tool") and not obj:IsDescendantOf(LocalPlayer.Character) then
            local handle = obj:FindFirstChild("Handle")
            if handle then
                for _, d in ipairs(handle:GetDescendants()) do
                    if d:IsA("Mesh") or d:IsA("SpecialMesh") or d:IsA("MeshPart") then
                        pcall(function() d:Destroy() end)
                    end
                end
            end
        end
    end)
    
    -- 12. Monitorar novos efeitos de iluminação
    local lightingConnection = Lighting.ChildAdded:Connect(function(e)
        if e:IsA("PostEffect") or e:IsA("BlurEffect") or e:IsA("BloomEffect") or 
           e:IsA("SunRaysEffect") or e:IsA("DepthOfFieldEffect") or e:IsA("ColorCorrectionEffect") or e:IsA("Atmosphere") then
            pcall(function() e.Enabled = false end)
        end
    end)
    
    -- 13. Monitorar novos Animators
    local animConnection = workspace.DescendantAdded:Connect(function(obj)
        if obj:IsA("Animator") then
            local model = obj:FindFirstAncestorOfClass("Model")
            if model and model ~= LocalPlayer.Character then
                for _, track in ipairs(obj:GetPlayingAnimationTracks()) do
                    pcall(function() track:Stop(0) end)
                end
            end
        end
    end)
    
    -- 14. Loop contínuo para manter otimizações (a cada 5 segundos)
    local loopConnection = RunService.Heartbeat:Connect(function()
        -- Apenas para garantir que as configurações de renderização permaneçam
        pcall(function()
            if settings().Rendering.QualityLevel ~= Enum.QualityLevel.Level01 then
                settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
            end
        end)
    end)
    
    -- ===== INFORMAÇÃO =====
    
    print("[FADED] Optimize + Anti Lag ativado com sucesso!")
    print("[FADED] FPS Boost e remoção de efeitos pesados aplicados.")
    
    -- Retorna as conexões para possível desativação futura
    return {
        connection = connection,
        lightingConnection = lightingConnection,
        animConnection = animConnection,
        loopConnection = loopConnection,
    }
end

-- =====================================================
-- 4. FUNÇÃO PARA DESATIVAR (OPCIONAL)
-- =====================================================

local function disableOptimizeAndAntiLag(connections)
    if not connections then return end
    
    print("[FADED] Desativando Optimize + Anti Lag...")
    
    -- Desconectar todas as conexões
    if connections.connection then
        pcall(function() connections.connection:Disconnect() end)
    end
    if connections.lightingConnection then
        pcall(function() connections.lightingConnection:Disconnect() end)
    end
    if connections.animConnection then
        pcall(function() connections.animConnection:Disconnect() end)
    end
    if connections.loopConnection then
        pcall(function() connections.loopConnection:Disconnect() end)
    end
    
    -- Restaurar configurações básicas
    pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
    end)
    
    pcall(function()
        Lighting.GlobalShadows = true
        Lighting.FogEnd = 100000
        Lighting.Brightness = 0.5
    end)
    
    print("[FADED] Optimize + Anti Lag desativado.")
end

-- =====================================================
-- 5. EXECUTAR (ATIVAR TUDO)
-- =====================================================

-- Ativa tudo imediatamente
local connections = enableOptimizeAndAntiLag()

-- Opcional: Desativar após 30 segundos (comente se não quiser)
-- task.delay(30, function()
--     disableOptimizeAndAntiLag(connections)
-- end)

-- =====================================================
-- 6. COMANDOS NO CONSOLE (OPCIONAL)
-- =====================================================

-- Para ativar novamente: enableOptimizeAndAntiLag()
-- Para desativar: disableOptimizeAndAntiLag(connections)
-- Para ver status: print("Optimize+AntiLag ativo:", connections ~= nil)

print("[FADED] Script carregado! Use enableOptimizeAndAntiLag() para ativar.")
print("[FADED] Use disableOptimizeAndAntiLag(connections) para desativar.")