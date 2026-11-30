require("mock/default")
require("com/const")
require("com/basic")
require("com/enum_const")
require("com/const_game_board")
require("com/const_display_board")
require("com/const_bp_display_board")
require("src/event_dev_board")
require("src/event_bp_display_board")

--- isGameModeSetable: Check if player can set game mode
--- @return boolean
local function isGameModeSetable()
    local publicService = GAME:getPublicService()

    -- game-mode can't be set in dev-mode
    if publicService:isDevMode() then
        broadcastToAll("Dev-Mode is enabled, please disable it first")
        return false
    end

    -- game-mode can't be set if it is already set
    if publicService:isGameModeSet() then
        broadcastToAll("Game mode is already set")
        return false
    end

    return true
end


--- setDeckPosition: Set the position of each deck in the game.
--- @param zoneReflect table<string, string[]>
local function setDeckPosition(zoneReflect)
    local publicService = GAME:getPublicService()

    for zoneName, deckList in pairs(zoneReflect) do
        -- get target position
        local zone = publicService:getPublicZone(zoneName)
        if not zone then
            error("fatal error: publicItemManager:getZone(\"" .. zoneName .. "\") is nil")
        end
        local deckSlot = zone.deck_slot
        if not deckSlot then
            error("fatal error: "..zoneName..".deck_slot is nil")
        end
        local pos = deckSlot:getPosition()
        if not pos then
            error("fatal error: "..zoneName..".deck_slot.getPosition() is nil")
        end
        local _initShift = 2.0
        local _eachShift = 1.0
        pos.y = pos.y + _initShift

        for _, prefix in ipairs(deckList) do
            -- get origin deck
            local eachDeck = publicService:getDevDeck(prefix)
            if not eachDeck or not isCardLike(eachDeck) then
                error("fatal error: getDevDeck[" .. prefix .. "] is nil")
            end
            eachDeck.clone({position = pos})
            pos.y = pos.y + _eachShift
        end
    end
end

--- set Board visibility
---@param boardReflect table<string, boolean>
local function setBoardVisibility(boardReflect)
    local publicService = GAME:getPublicService()
    for boardName, boardVisibility in pairs(boardReflect) do
        local eachBoard = publicService:getPublicBoard(boardName)
        if not eachBoard then
            error("fatal error: publicService:getPublicBoard(\"" .. boardName .. "\") is nil")
        end
        eachBoard:setVisible(boardVisibility)
        -- if board can be seen, it shall be interactable
        eachBoard:setInteractable(boardVisibility)
    end
end

--- update game goal
---@param gameGoal number
local function updateGameGoal(gameGoal)
    local publicService = GAME:getPublicService()
    local gameBoard = publicService:getPublicBoard(NAME_BOARD_GAME)
    if not gameBoard then
        error("fatal error: publicService:getPublicBoard(\"" .. gameBoard .. "\") is nil")
    end

    -- clean up
    local legendZone = publicService:getPublicZone(NAME_ZONE_LEGEND_DISPLAY)
    if not legendZone then
        error("fatal error: publicService:getPublicZone(\"" .. legendZone .. "\") is nil")
    end
    local legendDeckSlot = legendZone.deck_slot
    if not legendDeckSlot then
        error("fatal error: "..legendZone.name..".deck_slot is nil")
    end
    for _, card in ipairs(legendDeckSlot:getCardObjects()) do
        card.destruct()
    end

    -- setup legend card
    local prefix = PREFIX_LG_STD01
    local boardPattern = GAME_BOARD_PATTERN
    local dx, dz = GAME_BOARD_PATTERN.dx, GAME_BOARD_PATTERN.dz
    local pos = gameBoard:getPosition() + boardPattern.origin

    local deck = publicService:getDevDeck(prefix)
    if not deck or not isCardLike(deck) then
        error("fatal error: getDevDeck[" .. prefix .. "] is nil")
    end

    local dataList = LIST_PARAM_LEGEND_DISPLAY[gameGoal]
    for _, locData in ipairs(dataList) do
        local deckIdx = locData.index
        local idx, idz = locData.idx, locData.idz
        local eachPos = getOffsetPosition(pos, idx, idz, dx, dz)
        local eachRot = __CARD_ROTATION_FACE_UP
        local clonedDeck = deck.clone({position = eachPos, rotation = eachRot})
        local takeParam = {index = deckIdx - 1, position = eachPos, rotation = eachRot}
        clonedDeck.takeObject(takeParam).setLock(true)
        clonedDeck.destruct()
    end

end

--- update game deck set
---@param deckSet number
local function updateDeckSet(deckSet)
    -- clean up
    local publicService = GAME:getPublicService()
    for _, zoneName in ipairs({NAME_ZONE_CONVENTICLE, NAME_ZONE_MARKET}) do
        local zone = publicService:getPublicZone(zoneName)
        if not zone then
            error("fatal error: publicService:getPublicZone(\"" .. zoneName .. "\") is nil")
        end
        zone:destructDeck()
    end

    -- set new deck set
    if not EnumDeckSet(deckSet) then
        error("fatal error: not recognize deckSet: " .. tostring(deckSet))
    end
    local zoneReflect = {}
    if deckSet == EnumDeckSet.STD then
        zoneReflect[NAME_ZONE_CONVENTICLE] = {PREFIX_CO_STD02, PREFIX_CO_STD01,}
        zoneReflect[NAME_ZONE_MARKET] = {PREFIX_MA_STD02, PREFIX_MA_STD01,}
    elseif deckSet == EnumDeckSet.DLC01 then
        zoneReflect[NAME_ZONE_CONVENTICLE] = {PREFIX_CO_DLC01, PREFIX_CO_STD02, PREFIX_CO_STD01,}
        zoneReflect[NAME_ZONE_MARKET] = {PREFIX_MA_DLC01, PREFIX_MA_STD02, PREFIX_MA_STD01,}
    elseif deckSet == EnumDeckSet.DLC02 then
        zoneReflect[NAME_ZONE_CONVENTICLE] = {PREFIX_CO_DLC02, PREFIX_CO_DLC01, PREFIX_CO_STD02,}
        zoneReflect[NAME_ZONE_MARKET] = {PREFIX_MA_DLC02, PREFIX_MA_DLC01, PREFIX_MA_STD02,}
    elseif deckSet == EnumDeckSet.DLC03 then
        zoneReflect[NAME_ZONE_CONVENTICLE] = {PREFIX_CO_DLC03, PREFIX_CO_DLC02, PREFIX_CO_DLC01,}
        zoneReflect[NAME_ZONE_MARKET] = {PREFIX_MA_DLC03, PREFIX_MA_DLC02, PREFIX_MA_DLC01,}
    end

    -- set board visibility
    local boardReflect = {
        -- 旧机制面板：DLC01/DLC02/DLC03 显示
        [NAME_BOARD_MECHANISM] = (deckSet == EnumDeckSet.DLC01 or deckSet == EnumDeckSet.DLC02 or deckSet == EnumDeckSet.DLC03),
        -- 新机制面板：DLC03 显示
        [NAME_BOARD_MECHANISM_DLC03] = (deckSet == EnumDeckSet.DLC03 or false)
    }

    -- execution
    setDeckPosition(zoneReflect)
    setBoardVisibility(boardReflect)
end

-- update character mode
---@param characterMode number
local function updateCharacterMode(characterMode)
    -- clean up role pick zone
    local rolePickZone = GAME:getPublicService():getPublicZone(NAME_ZONE_ROLE_PICK)
    if not rolePickZone then
        error("fatal error: role pick zone is nil")
    end
    rolePickZone:destructDeck()

    if characterMode ~= EnumCharacterMode.NONE then
        local zoneReflect = {
            [NAME_ZONE_ROLE_PICK] = {PREFIX_RO_INT03, PREFIX_RO_INT02, PREFIX_RO_INT01}
        }
        setDeckPosition(zoneReflect)
    end

    if characterMode == EnumCharacterMode.BP then
        setBpDisplayBoardVisibility(true)
    else
        setBpDisplayBoardVisibility(false)
    end
end

-- update world (exploration zones only)
---@param world number
local function updateWorld(world)
    -- clean up exploration zones
    local publicService = GAME:getPublicService()
    for _, zoneName in ipairs({NAME_ZONE_MOUNTAIN, NAME_ZONE_FOREST, NAME_ZONE_DUNGEON}) do
        local zone = publicService:getPublicZone(zoneName)
        if not zone then
            error("fatal error: publicService:getPublicZone(\"" .. zoneName .. "\") is nil")
        end
        zone:destructDeck()
    end

    -- set new exploration decks
    local zoneReflect = {
        [NAME_ZONE_MOUNTAIN] = {PREFIX_DU_STD01, },
        [NAME_ZONE_FOREST] = {PREFIX_DU_STD01, },
        [NAME_ZONE_DUNGEON] = {PREFIX_DU_STD01, },
    }
    setDeckPosition(zoneReflect)
end

--- update game mode
---@param data table<string, any>: data to update
---@param forceUpdate boolean: force update all fields
function updateGameMode(data, forceUpdate)
    local paramDictAll = PARAM_GAME_BOARD_SWITCH_BUTTON_CHANGE
    local publicService = GAME:getPublicService()
    local gameModeManager = publicService:getGameModeManager()
    local gameBoard = publicService:getPublicBoard(NAME_BOARD_GAME)
    if not gameBoard then
        error("fatal error: gameBoard is nil")
    end

    -- 定义设置项与处理函数的映射，同时指定在paramDictAll中的索引位置
    local settingsMap = {
        { key = "game_goal",    handler = updateGameGoal },
        { key = "deck_set",     handler = updateDeckSet },
        { key = "world",        handler = updateWorld },
        { key = "character_mode", handler = updateCharacterMode },
    }
    local isSet = publicService:isGameModeSet()
    if isSet then
        gameBoard:editButton({index=0, color=__BUTTON_COLOR_DISABLE})
    end

    for index, setting in ipairs(settingsMap) do
        local key = setting.key
        local toRunFunc = setting.handler

        local currValue = gameModeManager[key]
        local newValue = data[key]
        if forceUpdate then newValue = currValue end

        if newValue ~= nil and (forceUpdate or currValue ~= newValue) then
            -- update game mode manager
            gameModeManager[key] = newValue

            --- this will result update
            if not isSet and toRunFunc ~= nil then
                toRunFunc(newValue)
            end

            -- update button info
            if paramDictAll[index] == nil then
                error("Missing paramDict for setting: " .. key)
            end
            local paramDict = paramDictAll[index]
            if type(paramDict) ~= "table" then
                error("paramDict is not a table")
            end
            local param = paramDict[newValue]
            if type(param) ~= "table" then
                error("param is not a table")
            end
            param.index = index
            param.color = isSet and __BUTTON_COLOR_DISABLE or param.color
            gameBoard:editButton(param)
        end
    end
end

--- a wrapper function to toggle between values
---@param valueType string: type of value to switch
---@param valueList table: value to switch between
---@param getCurrentValue function: callable func to get current value
---@param debounceTime? number: time to wait before allowing another click (in milliseconds)
local function onButtonClickToggle(valueType, valueList, getCurrentValue, debounceTime)
    -- use a closure to realize debounce
    debounceTime = debounceTime or 500 -- default debounce time is 200ms
    local lastClickTime = 0.0

    return function()
        local currentTime = Time.time * 1000 -- convert to milliseconds

        -- quick break if debounce time is not passed
        if currentTime - lastClickTime < debounceTime then return end

        lastClickTime = currentTime

        -- quick break if game mode is not setable
        if not isGameModeSetable() then return end

        local currentValue = getCurrentValue()
        local newValue = getNextValInValList(currentValue, valueList)
        updateGameMode({[valueType] = newValue}, false) -- 传递类型和新值
    end
end

onButtonClickSwitchGameGoal = onButtonClickToggle(
    "game_goal",
    {EnumGameGoal.QUICK, EnumGameGoal.STANDARD},
    function() return GAME:getPublicService():getGameModeManager().game_goal end
)

onButtonClickSwitchDeckSet = onButtonClickToggle(
    "deck_set",
    {EnumDeckSet.STD, EnumDeckSet.DLC03, EnumDeckSet.DLC02, EnumDeckSet.DLC01},
    function() return GAME:getPublicService():getGameModeManager().deck_set end
)

onButtonClickSwitchCharacterMode = onButtonClickToggle(
    "character_mode",
    {EnumCharacterMode.NONE, EnumCharacterMode.BP, EnumCharacterMode.RANDOM, EnumCharacterMode.FREE},
    function() return GAME:getPublicService():getGameModeManager().character_mode end
)

onButtonClickSwitchWorld = onButtonClickToggle(
    "world",
    {EnumWorld.WORLD_A, EnumWorld.WORLD_B},
    function() return GAME:getPublicService():getGameModeManager().world end
)


---@class EnumDialogSoloMode
---@field YES_12 string
---@field YES_10 string
---@field NO string
---@field TIMEOUT string
EnumDialogSoloMode = Enum({
    YES_12 = "新手Solo(12轮)",
    YES_10 = "老手Solo(10轮)",
    NO = "不开启",
    TIMEOUT = "超时"
})

function onButtonClickSetGameModeFinished(_, player_clicker_color, _)
    -- cache game instance
    local publicService = GAME:getPublicService()
    local playerService = GAME:getPlayerService()
    local turnManager = GAME:getTurnManager()
    local gameModeManager = publicService:getGameModeManager()

    -- quick break if game mode is not setable
    if not isGameModeSetable() then return end

    -- quick break if no player seated
    if playerService:getSeatedPlayerNum() == 0 then
        broadcastToAll("没有玩家就座, 请先就座")
        return
    end

    -- set game mode finished
    gameModeManager:setIsSet(true)
    updateGameMode({}, true)

    -- trigger game mode set event
    local character_mode = gameModeManager.character_mode
    applyBPStrategy(character_mode)

    -- extra setting solo mode
    if playerService:getSeatedPlayerNum() == 1 then
        broadcastToAll("检测到只有一名玩家, 请选择是否开启单人模式")
        local player = playerService:getPlayerObject(player_clicker_color)
        if not player then return end
        -- show dialog to player
        player.showOptionsDialog(
            "是否要开启单人模式？",
            {EnumDialogSoloMode.YES_12, EnumDialogSoloMode.YES_10, EnumDialogSoloMode.NO},
            1,
            function(selectedText, _, _)
                -- IF GAME HAS ALREADY STARTED, DO NOTHING
                if turnManager:isGameStart() then
                    broadcastToAll("游戏已经开局, 无法再开启单人模式")
                    return
                end
                -- IF NO is selected, do nothing
                if selectedText == EnumDialogSoloMode.NO then
                    return
                end

                gameModeManager:setIsSolo(EnumIsSolo.YES)
                if selectedText == EnumDialogSoloMode.YES_12 then
                    turnManager:setLastRound(12)
                elseif selectedText == EnumDialogSoloMode.YES_10 then
                    turnManager:setLastRound(10)
                end
                broadcastToAll("单人模式已开启, 总轮次数为: " .. turnManager:getLastRound())
            end
        )
    end
end