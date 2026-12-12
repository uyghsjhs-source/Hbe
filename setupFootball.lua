local function setupFootball(football)
    if football:FindFirstChild("Hitbox") then
        football.Hitbox.Size = Vector3.new(20, 20, 20)
    end
end

local existingFootball = workspace:FindFirstChild("Football")
if existingFootball then
    setupFootball(existingFootball)
end

workspace.ChildAdded:Connect(function(child)
    if child.Name == "Football" then
        task.wait(0.1)
        setupFootball(child)
    end
end)

while true do
    local football = workspace:FindFirstChild("Football")
    if football and football:FindFirstChild("Hitbox") then
        football.Hitbox.Size = Vector3.new(12, 12, 12)
    end
    task.wait()
end
