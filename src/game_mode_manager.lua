require("com/enum_const")

---@class GameModeManager
---@field is_set boolean
---@field deck_set number: default as EnumDeckSet.STD
---@field game_goal number: default as EnumGameGoal.QUICK
---@field is_solo number: default as EnumIsSolo.NO
---@field character_mode number: default as EnumCharacterMode.NONE
---@field world number: default as EnumWorld.WORLD_A
---@field setIsSet fun(self: GameModeManager, isSet: boolean): GameModeManager
---@field setDeckSet fun(self: GameModeManager, deckSet: number): GameModeManager
---@field setGameGoal fun(self: GameModeManager, gameGoal: number): GameModeManager
---@field setIsSolo fun(self: GameModeManager, isSolo: number): GameModeManager
---@field setCharacterMode fun(self: GameModeManager, characterMode: number): GameModeManager
---@field setWorld fun(self: GameModeManager, world: number): GameModeManager
---@field set fun(self: GameModeManager, data: table): GameModeManager
---@field onSave fun(self: GameModeManager): table
---@field onSnapshot fun(self: GameModeManager): table
---@field onLoad fun(self: GameModeManager, data: table): GameModeManager

---@return GameModeManager
function FactoryCreateGameModeManager()
    ---@type GameModeManager
    ---@diagnostic disable-next-line: missing-fields
    local game_mode_manager = {
        is_set = false,
        character_mode = EnumCharacterMode.NONE,
        deck_set = EnumDeckSet.STD,
        game_goal = EnumGameGoal.QUICK,
        is_solo = EnumIsSolo.NO,
        world = EnumWorld.WORLD_A
    }

    -- set functions
    function game_mode_manager:setIsSet(isSet)
        if isSet ~= nil and type(isSet) == "boolean" then
            self.is_set = isSet
        end
        return self
    end

    function game_mode_manager:setDeckSet(deckSet)
        if EnumDeckSet(deckSet) then
            self.deck_set = deckSet
        end
        return self
    end

    function game_mode_manager:setGameGoal(gameGoal)
        if EnumGameGoal(gameGoal) then
            self.game_goal = gameGoal
        end
        return self
    end

    function game_mode_manager:setIsSolo(isSolo)
        if EnumIsSolo(isSolo) then
            self.is_solo = isSolo
        end
        return self
    end

    function game_mode_manager:setCharacterMode(characterMode)
        if EnumCharacterMode(characterMode) then
            self.character_mode = characterMode
        end
        return self
    end

    function game_mode_manager:setWorld(world)
        if EnumWorld(world) then
            self.world = world
        end
        return self
    end

    -- onLoad and onSave
    function game_mode_manager:set(data)
        if data ~= nil then
            self:setIsSet(data.is_set)
                :setDeckSet(data.deck_set)
                :setGameGoal(data.game_goal)
                :setIsSolo(data.is_solo)
                :setCharacterMode(data.character_mode)
                :setWorld(data.world)
        end
        return self
    end

    function game_mode_manager:onSave()
        return {
            is_set = self.is_set,
            deck_set = self.deck_set,
            game_goal = self.game_goal,
            is_solo = self.is_solo,
            character_mode = self.character_mode,
            world = self.world,
        }
    end

    function game_mode_manager:onSnapshot()
        return self:onSave()
    end

    ---@param data table: onLoad data
    ---@return GameModeManager
    function game_mode_manager:onLoad(data)
        return self:set(data)
    end

    return game_mode_manager
end