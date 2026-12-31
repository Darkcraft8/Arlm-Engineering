require "/shared/darkcraft8/indev/object/premade/processor.lua"
local heatLossTime = 4
local heatLossTimer = 0
function init()
    message.setHandler("resources", function(msgName, isLocal, requestType, resourceName)
        if not requestType then return end
        if not resourceName then return end
        if (string.lower(requestType) == "amount") then
            return d8Object:resource(resourceName)
        elseif (string.lower(requestType) == "max") then
            return d8Object:resourceMax(resourceName)
        elseif (string.lower(requestType) == "min") then
            return d8Object:resourceMin(resourceName)
        end
    end)
end

function update(dt)
    d8_processor.update(dt)
    --object.say(string.format("Heat Left : %s, Delta Time : %s", d8Object:resource("heat"), dt))
    if d8Object:resourcePositive("heat") then
        animator.setAnimationState("activity", "work")
        if heatLossTimer <= 0 then
            d8Object:modiffResource("heat", "sub", 2 * dt)
            heatLossTimer = copy(heatLossTime)
        else
            heatLossTimer = heatLossTimer - dt
        end
    else
        animator.setAnimationState("activity", "idle")
    end
end