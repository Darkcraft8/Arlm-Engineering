require "/scripts/util.lua"

function build(directory, config, parameters, level, seed)
    local function configParam(paramName, defaultVal)
        if parameters[paramName] then
            return parameters[paramName]
        elseif config[paramName] then
            return config[paramName]
        else
            return defaultVal
        end
    end

    local level, speedMul = configParam("level", 1), configParam("speedMul", 1)
    
    config.tooltipFields.levelLabel = level
    config.tooltipFields.speedMulLabel = speedMul

    return config, parameters
end
