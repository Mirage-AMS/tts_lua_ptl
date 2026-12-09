require("com/const")
require("com/enum_const")
require("com/const_dev_board")
require("com/object_type")
require("src/card")

local function isDevDeckRegistrationDebugTarget(prefix)
    return DEV_DECK_REGISTRATION_DEBUG
        and (DEV_DECK_REGISTRATION_DEBUG_PREFIX == nil or DEV_DECK_REGISTRATION_DEBUG_PREFIX == prefix)
end

local function logDevDeckSnapshot(prefix, phase, deck)
    local objects = deck.getObjects()
    print(string.format(
        "[DEV-DECK-DEBUG][%s][%s] time=%s deckGuid=%s count=%d",
        prefix,
        phase,
        tostring(Time.time),
        tostring(deck.getGUID()),
        #objects
    ))
    for idx, card in ipairs(objects) do
        print(string.format(
            "[DEV-DECK-DEBUG][%s][%s][%02d] guid=%s name=%s nickname=%s memo=%s cardID=%s deckID=%s quantity=%s",
            prefix,
            phase,
            idx,
            tostring(card.guid),
            tostring(card.name),
            tostring(card.nickname),
            tostring(card.memo),
            tostring(card.cardID),
            tostring(card.deckID),
            tostring(card.quantity)
        ))
    end
end

--- Toggle detailed diagnostics for development deck registration.
function toggleDevDeckRegistrationDebug()
    DEV_DECK_REGISTRATION_DEBUG = not DEV_DECK_REGISTRATION_DEBUG
    local prefix = DEV_DECK_REGISTRATION_DEBUG_PREFIX or "all decks"
    print(string.format(
        "[DEV-DECK-DEBUG] enabled=%s prefix=%s",
        tostring(DEV_DECK_REGISTRATION_DEBUG),
        prefix
    ))
end

--- Dump the current contained-card order for one deck or the configured debug target.
---@param prefix string|nil
function debugDevDeckRegistrationState(prefix)
    local publicService = GAME:getPublicService()
    local targetPrefix = prefix or DEV_DECK_REGISTRATION_DEBUG_PREFIX
    local found = false
    for _, deckPrefix in ipairs(DECK_LIST) do
        if targetPrefix == nil or targetPrefix == deckPrefix then
            local deck = publicService:getDevDeck(deckPrefix)
            if not deck or not isCardLike(deck) then
                error("fatal error: getDevDeck[" .. deckPrefix .. "] is nil")
            end
            logDevDeckSnapshot(deckPrefix, "manual-snapshot", deck)
            found = true
        end
    end
    if not found then
        error("fatal error: development deck prefix not found: " .. tostring(targetPrefix))
    end
end

-- registerDeckInfo: Register deck information for the game.
function registerDeckInfo()

    local devZoneName = NAME_ZONE_DEVELOPMENT
    local publicService = GAME:getPublicService()
    local publicItemManager = GAME:getPublicItemManager()
    if not publicItemManager then
        error("fatal error: publicItemManager is nil")
    end
    local devZone = publicItemManager:getZone(devZoneName)
    if not devZone then
        error("fatal error: devZone is nil")
    end
    local devZoneDisplaySlots= devZone.display_slots
    if not devZoneDisplaySlots then
        error("fatal error: devZoneDisplaySlots is nil")
    end

    -- var init
    local all_deck_list = DECK_LIST
    local all_infos = DECK_INFO

    for _, prefix in ipairs(all_deck_list) do
        -- deck
        local eachDeck = publicService:getDevDeck(prefix)
        if not isCardLike(eachDeck) then
            error("fatal error: getDevDeck[" .. prefix .. "] is nil")
        end
        if isDevDeckRegistrationDebugTarget(prefix) then
            logDevDeckSnapshot(prefix, "before-extraction", eachDeck)
        end

        -- info
        local eachInfo = {}
        local eachDeckInfo = all_infos[prefix]
        for idx = 1, #eachDeckInfo do
            local eachCardInfo = {
                name = eachDeckInfo[idx],
                memo = prefix .. "_" .. string.format("%02d", idx)
            }
            table.insert(eachInfo, eachCardInfo)
        end

        registerCard(eachDeck, eachInfo, prefix)
    end
end

--- checkDeckInfo: Re-Check the information of development decks after the game starts.
function checkDeckInfo()
    ---@type string[]
    local all_deck_list = DECK_LIST
    ---@type table<string, string[]>
    local all_deck_info = DECK_INFO

    local publicService = GAME:getPublicService()

    for _, prefix in ipairs(all_deck_list) do
        local eachDeck = publicService:getDevDeck(prefix)
        local eachDeckInfo = all_deck_info[prefix]
        if eachDeckInfo == nil or #eachDeckInfo <= 0 then
            error("fatal error: devDeck[" .. prefix .. "] info is nil")
        end
        if eachDeck == nil or not isCardLike(eachDeck) then
            error("fatal error: getDevDeck[" .. prefix .. "] is nil")
        end
        local eachDeckGetObjects = eachDeck.getObjects()
        if isDevDeckRegistrationDebugTarget(prefix) then
            logDevDeckSnapshot(prefix, "after-merge", eachDeck)
        end

        --- check count
        if #eachDeckGetObjects ~= #eachDeckInfo then
            error("fatal error: devDeck[" .. prefix .. "] card count mismatch" .. #eachDeckGetObjects .. " != " .. #eachDeckInfo)
        end

        --- check specific card
        for idx, eachCard in ipairs(eachDeckGetObjects) do
            if eachCard.name ~= eachDeckInfo[idx] then
                print("warning: devDeck[" .. prefix .. "] card name mismatch" .. eachCard.name .. " != " .. eachDeckInfo[idx])
            end
            if isDevDeckRegistrationDebugTarget(prefix) then
                local expectedMemo = prefix .. "_" .. string.format("%02d", idx)
                if eachCard.memo ~= expectedMemo then
                    print(string.format(
                        "[DEV-DECK-DEBUG][%s][after-merge][%02d] memo mismatch actual=%s expected=%s",
                        prefix,
                        idx,
                        tostring(eachCard.memo),
                        expectedMemo
                    ))
                end
            end
        end
    end

    print("checkDeckInfo: done")
end

--- setDevBoardHidden: Hide the development board and all its components.
function setDevBoardHidden()
    local publicService = GAME:getPublicService()

    --- hide dev board
    local devBoardName = NAME_BOARD_DEVELOPMENT
    local devBoard = publicService:getPublicBoard(devBoardName)
    if not devBoard or not devBoard.object then
        error("fatal error: devBoard not found")
    end
    local hideId = devBoard:getHideId()
    devBoard:setVisible(false)

    --- hide dev zone's cards
    local devZoneName = NAME_ZONE_DEVELOPMENT
    local devZone = publicService:getPublicZone(devZoneName)
    if not devZone then
        error("fatal error: devZone is nil")
    end
    local devZoneDisplaySlots= devZone.display_slots
    if not devZoneDisplaySlots then
        error("fatal error: devZoneDisplaySlots is nil")
    end
    local all_deck_list = DECK_LIST
    for _, prefix in ipairs(all_deck_list) do
        -- deck
        local eachDeck = publicService:getDevDeck(prefix)
        if not eachDeck then
            error("fatal error: getDevDeck[" .. prefix .. "] is nil")
        end
        eachDeck.attachInvisibleHider(hideId, true)
    end
end


--- setupContainer: Set up the container for development cards.
function setupContainer()
    ---@type table<string, {origin: number, prefix: string, index: number, flip?: boolean}>
    local registerContainerInfo = CONTAINER_REGISTER_DICT
    local publicService = GAME:getPublicService()
    local publicItemManager = GAME:getPublicItemManager()

    for key, info in pairs(registerContainerInfo) do
        --- init
        local targetContainer = publicItemManager:getContainer(key)
        if not targetContainer then
            error("fatal error: container[" .. key .. "] is nil")
        end
        local pos = targetContainer:getPosition()
        local origin = info.origin
        local prefix = info.prefix
        local takeItem

        --- take item
        if origin == EnumItemOrigin.DEV_DECK then
            local deckIdx = info.index
            local devDeck = publicService:getDevDeck(prefix)
            if not devDeck then
                error("fatal error: devDeck[" .. prefix .. "] is nil")
            end
            local isFlip = true
            if info.flip ~= nil then isFlip = info.flip end
            local rot = isFlip and __CARD_ROTATION_FACE_UP or __CARD_ROTATION_FACE_DOWN
            local pos = pos + Vector(0, 5, 0)
            local clonedDeck = devDeck.clone({position = pos})
            local takeParam = {index = deckIdx - 1, position = pos, rotation = rot}
            takeItem = clonedDeck.takeObject(takeParam)
            clonedDeck.destruct()
        end
    end
end
