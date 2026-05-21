
local bikeIDs = {
    [509] = true, [481] = true, [510] = true,
    [462] = true, [521] = true, [463] = true, [522] = true,
    [461] = true, [448] = true, [468] = true, [586] = true
}


function isBike(vehicle)
    if not vehicle or not isElement(vehicle) then return false end
    local model = getElementModel(vehicle)
    return bikeIDs[model] == true
end

function hasDoor(vehicle, door)
    return getVehicleDoorState(vehicle, door) ~= -1
end

function toggleDoor(source, doorID, allowedSeats)
    local vehicle = getPedOccupiedVehicle(source)
    if not vehicle or isBike(vehicle) then return end


    if isVehicleLocked(vehicle) then
exports["waleedNotifications"]:show_box(source, "ALL DOORS IS LOCKED.", "error")
        return
    end


    if allowedSeats then
        local seat = getPedOccupiedVehicleSeat(source)
        if not allowedSeats[seat] and seat ~= 0 then return end
    end

    if not hasDoor(vehicle, doorID) then return end


    local ratio = getVehicleDoorOpenRatio(vehicle, doorID)
    setVehicleDoorOpenRatio(vehicle, doorID, ratio <= 0 and 1 or 0, 2500)
end




addEvent("Chefao_P1", true)
addEventHandler("Chefao_P1", root, function()
    toggleDoor(source, 2, {[2] = true})
end)


addEvent("Chefao_P2", true)
addEventHandler("Chefao_P2", root, function()
    toggleDoor(source, 3, {[1] = true})
end)

addEvent("Chefao_P3", true)
addEventHandler("Chefao_P3", root, function()
    toggleDoor(source, 4, {[2] = true})
end)


addEvent("Chefao_P4", true)
addEventHandler("Chefao_P4", root, function()
    toggleDoor(source, 5, {[3] = true})
end)


addEvent("porta6", true)
addEventHandler("porta6", root, function()
    toggleDoor(source, 1)
end)

addEvent("porta0", true)
addEventHandler("porta0", root, function()
    toggleDoor(source, 0)
end)
