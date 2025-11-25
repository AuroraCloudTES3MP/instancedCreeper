--instancedCreeper v0.1

instanceHandler = {}
instancedAreaMsg = {"Caldera, Ghorak Manor"}
--make more future use of this
instanceHandler.instancedSpawn = {
    cellDescription = "Caldera, Ghorak Manor",
    position = {-464, -12, 129},
    rotation = {0.09375, 1.6},
}

instanceHandler.postInit = function(eventStatus)
--[[
	TODO: create actual cell record
]]
if eventStatus.validCustomHandlers then
end
end

instanceHandler.OnCellLoad = function(eventStatus, pid)

if eventStatus.validCustomHandlers then
		local cell = tes3mp.GetCell(pid)					
		if tableHelper.containsValue(instancedAreaMsg, cell) == true then
		
		--TODO: send player to the custom cell a better way
			local pName = Players[pid].accountName
            cellUsed = tableHelper.shallowCopy(instanceHandler.instancedSpawn)
            local originalCellDescription = cellUsed.cellDescription
			
			tes3mp.SendMessage(pid, color.Green .. "You entered instanced area\n")

			tes3mp.SetCell(pid, "Caldera, Ghorak Manor (Instanced) for " .. pName)
			tes3mp.SendCell(pid)
			tes3mp.SetPos(pid, -464, -12, 129)
			tes3mp.SetRot(pid, 0, 1.6)
			tes3mp.SendPos(pid)
			--logicHandler.RunConsoleCommandOnPlayer(pid, "coc \"Caldera, Ghorak Manor (Instanced) for " .. pName.."\"")
		
	end			
end
end

instanceHandler.OnConnect = function(eventStatus, pid)

        if instanceHandler.instancedSpawn ~= nil then
            cellUsed = tableHelper.shallowCopy(instanceHandler.instancedSpawn)
            local originalCellDescription = cellUsed.cellDescription
			local pName = Players[pid].accountName
			
            cellUsed.cellDescription = originalCellDescription .. " (Instanced) for " .. pName
            tes3mp.ClearRecords()
            tes3mp.SetRecordType(enumerations.recordType["CELL"])			
            packetBuilder.AddCellRecord(cellUsed.cellDescription, {baseId = originalCellDescription})
            tes3mp.SendRecordDynamic(pid, false, false)

	
		end
	end


customEventHooks.registerHandler("OnPlayerCellChange", instanceHandler.OnCellLoad)
customEventHooks.registerHandler("OnPlayerConnect", instanceHandler.OnConnect)
customEventHooks.registerHandler("OnServerPostInit", instanceHandler.postInit)

--[[

Sources

eventHandler.lua:438

        -- Send instanced spawn cell record now so it has time to arrive
        if config.useinstancedSpawn == true and config.instancedSpawn ~= nil then
            cellUsed = tableHelper.shallowCopy(config.instancedSpawn)
            local originalCellDescription = cellUsed.cellDescription
            cellUsed.cellDescription = originalCellDescription .. " - Instance for " .. playerName

            tes3mp.ClearRecords()
            tes3mp.SetRecordType(enumerations.recordType["CELL"])
            packetBuilder.AddCellRecord(cellUsed.cellDescription, {baseId = originalCellDescription})
            tes3mp.SendRecordDynamic(pid, false, false)
        end


config.lua		
-- Where players will be spawned if an instanced spawn is desired, with a different clean copy of

config.instancedSpawn = {
    cellDescription = "Seyda Neen, Census and Excise Office",
    position = {1130.3388671875, -387.14947509766, 193},
    rotation = {0.09375, 1.5078122615814},
	
}
			
		
]]