-- Optional isolated lab entry only. Normal object interactions never use this helper.
exports.spawnmanager:setAutoSpawnCallback(function()
    exports.spawnmanager:spawnPlayer({
        x = -1290.0, y = -3384.0, z = 13.95, heading = 55.0,
        model = 'a_m_m_skater_01', skipFade = false
    })
end)
exports.spawnmanager:setAutoSpawn(true)
