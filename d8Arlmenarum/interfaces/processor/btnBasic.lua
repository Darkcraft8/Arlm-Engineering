-- basic btns functions
btnFunc = {} -- trust the process
function btnPressed(widgetName)
    local attemptCall = (widget.getData(widgetName) or {}).btnCall or widgetName
    if btnFunc[attemptCall] then btnFunc[attemptCall]() end
end

inputSlot, outputSlot = nil, nil
function btnFunc.takeInput()
    for i, slot in pairs(inputSlot or {}) do
        local itemDescriptor = world.containerItemAt(pane.containerEntityId(), tonumber(slot - 1))
        if itemDescriptor then 
            player.giveItem(itemDescriptor)
            world.containerTakeAt(pane.containerEntityId(), tonumber(slot - 1))
        end
    end
end

function btnFunc.takeOutput()
    for i, slot in pairs(outputSlot or {}) do
        local itemDescriptor = world.containerItemAt(pane.containerEntityId(), tonumber(slot - 1))
        if itemDescriptor then 
            player.giveItem(itemDescriptor)
            world.containerTakeAt(pane.containerEntityId(), tonumber(slot - 1))
        end
    end
end

function btnFunc.clear()
    inventory = world.containerItems(pane.containerEntityId())
    for slot, itemDescriptor in pairs(inventory) do
        if itemDescriptor then player.giveItem(itemDescriptor) end
    end
    world.containerTakeAll(pane.containerEntityId())
end