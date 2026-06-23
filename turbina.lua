local turbine = peripheral.find("BigReactors-Turbine") or peripheral.find("turbine") or peripheral.wrap("back")
local monitor = peripheral.find("monitor")

if not turbine then
    error("Turbina não encontrada")
end

if not monitor then
    error("Monitor não encontrado")
end

monitor.setTextScale(1)

while true do

    -- ENERGIA (compatível com versões diferentes)
    local energy = (turbine.getEnergyStored and turbine.getEnergyStored()) or 0

    local maxEnergy = 1
    if turbine.getEnergyCapacity then
        maxEnergy = turbine.getEnergyCapacity()
    end

    local percent = (energy / maxEnergy) * 100

    -- CONTROLE DA TURBINA
    if percent >= 80 then
        if turbine.setActive then turbine.setActive(false) end
    else
        if turbine.setActive then turbine.setActive(true) end

        local speed = (turbine.getRotorSpeed and turbine.getRotorSpeed()) or 0

        if speed < 1750 then
            if turbine.setInductorEngaged then turbine.setInductorEngaged(false) end
        elseif speed > 1950 then
            if turbine.setInductorEngaged then turbine.setInductorEngaged(true) end
        end
    end

    -- MONITOR
    monitor.clear()

    monitor.setCursorPos(1,1)
    monitor.write("Turbina")

    monitor.setCursorPos(1,3)
    monitor.write("Energia:")

    monitor.setCursorPos(1,4)
    monitor.write(string.format("%.1f%%", percent))

    monitor.setCursorPos(1,6)
    monitor.write("RPM:")

    local speed = (turbine.getRotorSpeed and turbine.getRotorSpeed()) or 0
    monitor.setCursorPos(1,7)
    monitor.write(tostring(math.floor(speed)))

    monitor.setCursorPos(1,9)
    monitor.write("RF/t:")

    local rf = (turbine.getEnergyProducedLastTick and turbine.getEnergyProducedLastTick()) or 0
    monitor.setCursorPos(1,10)
    monitor.write(tostring(math.floor(rf)))

    monitor.setCursorPos(1,12)
    local coils = (turbine.getInductorEngaged and turbine.getInductorEngaged()) or false

    if coils then
        monitor.write("Coils: ON")
    else
        monitor.write("Coils: OFF")
    end

    monitor.setCursorPos(1,14)
    if percent >= 80 then
        monitor.write("Turbina: OFF")
    else
        monitor.write("Turbina: ON")
    end

    sleep(1)
end
