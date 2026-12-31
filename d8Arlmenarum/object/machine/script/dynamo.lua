require "/shared/darkcraft8/indev/object/premade/processor.lua" -- use processor as base

processor.setRecipe = function(recipe)
    if recipe then
        if type(recipe) == "string" then recipe = root.assetJson(recipe) end
        if d8Object:canCraft(recipe, processor.inputSlot, processor.outputSlot) then
            local recipe = copy(recipe)
            processor.state = "working"
            processor.curRecipe = recipe
            processor.curProgress = 0
            local duration = recipe.duration or 1
            if duration == 0 then duration = 1 end
            processor.curProgressSpeed = 0 + ( ((storage.resources["torque"] or 1) / 60) - (1 / 60) )
        end
    else
        processor:clearRecipe()
    end
end