require "/shared/darkcraft8/indev/object/parts/inventory.lua"
require "/d8Arlmenarum/interfaces/processor/btnBasic.lua"

local objectId = nil
local objectCfg = nil
local inventory = {}
local heatFillImg = "/assetmissing.png"
local progressFillImg = "/assetmissing.png"
function init()
    d8Object.entityId = pane.containerEntityId()
    objectCfg = world.getObjectParameter(d8Object.entityId, "", {})
    inputSlot, outputSlot = objectCfg.inputSlot, objectCfg.outputSlot
    heatFillImg = config.getParameter("heatFillImg", "/d8Arlmenarum/interfaces/processor/bloomery/heatMeterFill.png")
    progressFillImg = config.getParameter("progressFillImg", "/d8Arlmenarum/interfaces/processor/bloomery/progressMeterFill.png")
end

function update(dt)
    if world.entityExists(d8Object.entityId) then
        updateHeatDisplay(dt)
        updateProgressDisplay(dt)
    end
end

function uninit()
    if world.entityExists(d8Object.entityId) then
        world.sendEntityMessage(d8Object.entityId, "d8_processor", "ping")
    end
    pane.dismiss()
end

local heatPromise
local maxHeat
function updateHeatDisplay(dt)
    if not maxHeat then
        if not heatPromise then
            heatPromise = world.sendEntityMessage(d8Object.entityId, "resources", "max", "heat")
        end
        if heatPromise:finished() then
            local heat = heatPromise:result()
            local err = heatPromise:error()
            sb.setLogMap("-1, Bloomery :"..d8Object.entityId, "maxHeat : %s", heat or err)
            if (type(heat) == "number") then
                heatPromise = nil
                maxHeat = heat
            end
        end
        return
    end
    if not heatPromise then
        heatPromise = world.sendEntityMessage(d8Object.entityId, "resources", "amount", "heat")
    end
    if heatPromise:finished() then
        local heat = heatPromise:result()
        local err = heatPromise:error()
        sb.setLogMap("-1, Bloomery :"..d8Object.entityId, "heat : %s", heat or err)
        if (type(heat) == "number") then
            heatPromise = nil
            local imageSize = root.imageSize(heatFillImg)
            local percent = heat / maxHeat
            local newImg = string.format(
                "%s?crop;0=0;%s=%s",
                heatFillImg,
                util.clamp(math.floor((imageSize[1] * percent) + 0.5), 0, imageSize[1]),
                imageSize[2]
            )
            --sb.logInfo("heatFill : %s", newImg)
            widget.setImage("heatFill", newImg)
            widget.setVisible("heatFill", true)
        end
    end
end

local progressPromise
function updateProgressDisplay(dt)
    if not progressPromise then
        progressPromise = world.sendEntityMessage(d8Object.entityId, "d8_processor", "progress")
    end
    if progressPromise:finished() then
        local percent = progressPromise:result()
        local err = progressPromise:error()

        if (type(percent) == "number") then
            progressPromise = nil
            local imageSize = root.imageSize(progressFillImg)
            local newImg = string.format(
                "%s?crop;0=0;%s=%s",
                progressFillImg,
                util.clamp(math.floor((imageSize[1] * percent) + 0.5), 0, imageSize[1]),
                imageSize[2]
            )
            --sb.logInfo("progressFill : %s", newImg)
            widget.setImage("progressFill", newImg)
            widget.setVisible("progressFill", true)
        end
    end
end