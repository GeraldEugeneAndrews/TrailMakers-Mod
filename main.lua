function addUiForPlayer(playerId)
    tm.playerUI.AddUIText(
        playerId,
        "helloText",
        "Your Player ID is: " .. playerId,
        onHelloText
    )
    tm.playerUI.AddUIText(playerId, "posX", "X: 0", onHelloText)
    tm.playerUI.AddUIText(playerId, "posY", "Y: 0", onHelloText)
    tm.playerUI.AddUIText(playerId, "posZ", "Z: 0", onHelloText)

    tm.playerUI.AddUIButton(
        playerId,
        "gravityButtonLow",
        "Low Gravity",
        onGravityButtonLow
    )
    tm.playerUI.AddUIButton(
        playerId,
        "gravityButtonNorm",
        "Normal Gravity",
        onGravityButtonNorm
    )
end

function onGravityButtonLow(callbackData)
    tm.physics.SetGravity(2)
end

function onGravityButtonNorm(callbackData)
    tm.physics.SetGravity(5)
end

function onHelloText(callbackData)
end

function onPlayerJoined(player)
    tm.os.Log("Player joined: " .. player.playerId)
    addUiForPlayer(player.playerId)
end

function update()
    local playerList = tm.players.CurrentPlayers()

    for key, player in pairs(playerList) do
        local pos = tm.players.GetPlayerTransform(player.playerId).GetPosition()

        if pos ~= nil then

            tm.playerUI.SetUIValue(player.playerId, "posX", "X: " .. pos.x)
            tm.playerUI.SetUIValue(player.playerId, "posY", "Y: " .. pos.y)
            tm.playerUI.SetUIValue(player.playerId, "posZ", "Z: " .. pos.z)
        end
    end
end

tm.players.OnPlayerJoined.add(onPlayerJoined)