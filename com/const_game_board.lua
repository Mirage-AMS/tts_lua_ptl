require("mock/default")
require("com/enum_const")

--Boards ----------------------------------------------------------------------------------
NAME_BOARD_GAME = "game_board"
NAME_BOARD_MECHANISM = "mechanism_board"
NAME_BOARD_MECHANISM_DLC03 = "mechanism_board_dlc03"

-- Buttons ----------------------------------------------------------------------------
GAME_BOARD_BUTTON_SCALE = {x=0.6,z=0.6,y=1}
GAME_BOARD_BUTTON_WIDTH = 400
GAME_BOARD_BUTTON_HEIGHT = 200
GAME_BOARD_BUTTON_FONT_SIZE = 80

PARAM_GAME_BOARD_BUTTON_FINISH = {
    click_function="onButtonClickSetGameModeFinished",
    function_owner = self,
    width = 400, height = 400,
    scale=GAME_BOARD_BUTTON_SCALE, font_size=120,
    position = Vector(0.80, 1.0, -0.65),
    label = "确认", tooltip = "点击以确认游玩模式设置",
}

PARAM_GAME_BOARD_BUTTON_SWITCH_GAME_GOAL = {
    click_function="onButtonClickSwitchGameGoal",
    function_owner = self,
    width = GAME_BOARD_BUTTON_WIDTH, height = GAME_BOARD_BUTTON_HEIGHT,
    scale=GAME_BOARD_BUTTON_SCALE, font_size=GAME_BOARD_BUTTON_FONT_SIZE,
    position = Vector(-0.65, 1.0, -0.78),
}

PARAM_GAME_BOARD_BUTTON_SWITCH_DECK_SET = {
    click_function="onButtonClickSwitchDeckSet",
    function_owner = self,
    width = GAME_BOARD_BUTTON_WIDTH, height = GAME_BOARD_BUTTON_HEIGHT,
    scale=GAME_BOARD_BUTTON_SCALE, font_size=GAME_BOARD_BUTTON_FONT_SIZE,
    position = Vector(0.05, 1.0, -0.78),
}

PARAM_GAME_BOARD_BUTTON_SWITCH_ROLE = {
    click_function="onButtonClickSwitchWorld",
    function_owner = self,
    width = GAME_BOARD_BUTTON_WIDTH, height = GAME_BOARD_BUTTON_HEIGHT,
    scale=GAME_BOARD_BUTTON_SCALE, font_size=GAME_BOARD_BUTTON_FONT_SIZE,
    position = Vector(-0.65, 1.0, -0.53),
}

PARAM_GAME_BOARD_BUTTON_SWITCH_BP_STRATEGY = {
    click_function="onButtonClickSwitchCharacterMode",
    function_owner = self,
    width = GAME_BOARD_BUTTON_WIDTH, height = GAME_BOARD_BUTTON_HEIGHT,
    scale=GAME_BOARD_BUTTON_SCALE, font_size=GAME_BOARD_BUTTON_FONT_SIZE,
    position = Vector(0.05, 1.0, -0.53),
}

PARAM_GAME_BOARD_SWITCH_BUTTON_CHANGE = {
    [1] = {
        [EnumGameGoal.QUICK] = {label = "传奇-快速", tooltip = "点击切换至传奇-标准", color = __BUTTON_COLOR_DEFAULT},
        [EnumGameGoal.STANDARD] = {label = "传奇-标准", tooltip = "点击切换至传奇-快速", color = __BUTTON_COLOR_YELLOW},
    },
    [2] = {
        [EnumDeckSet.STD] = {label = "环境-新手", tooltip = "点击切换至环境-标准（C/D/E）", color = __BUTTON_COLOR_DEFAULT},
        [EnumDeckSet.DLC03] = {label ="环境-标准", tooltip = "点击切换至环境-退标1（B/C/D）", color = __BUTTON_COLOR_PURPLE},
        [EnumDeckSet.DLC02] = {label ="环境-退标1", tooltip = "点击切换至环境-退标2（A/B/C）", color = __BUTTON_COLOR_YELLOW},
        [EnumDeckSet.DLC01] = {label ="环境-退标2", tooltip = "点击切换至环境-新手（A/B）", color = __BUTTON_COLOR_GREEN},
    },
    [3] = {
        [EnumWorld.WORLD_A] = {label = "世界-标准", tooltip = "新世界开发中，尽情期待", color = __BUTTON_COLOR_DEFAULT},
        [EnumWorld.WORLD_B] = {label = "世界-标准", tooltip = "新世界开发中，尽情期待", color = __BUTTON_COLOR_DEFAULT},
    },
    [4] = {
        [EnumCharacterMode.NONE] = {label = "角色-无", tooltip = "点击切换至 BP 角色", color = __BUTTON_COLOR_DEFAULT},
        [EnumCharacterMode.BP] = {label = "角色-BP", tooltip = "点击切换至随机角色", color = __BUTTON_COLOR_GREEN},
        [EnumCharacterMode.RANDOM] = {label = "角色-随机", tooltip = "点击切换至自由角色", color = __BUTTON_COLOR_PURPLE},
        [EnumCharacterMode.FREE] = {label = "角色-自由", tooltip = "点击切换至无角色", color = __BUTTON_COLOR_YELLOW},
    },
}

LIST_PARAM_GAME_BOARD_BUTTONS = {
    PARAM_GAME_BOARD_BUTTON_FINISH,
    PARAM_GAME_BOARD_BUTTON_SWITCH_GAME_GOAL,
    PARAM_GAME_BOARD_BUTTON_SWITCH_DECK_SET,
    PARAM_GAME_BOARD_BUTTON_SWITCH_ROLE,
    PARAM_GAME_BOARD_BUTTON_SWITCH_BP_STRATEGY
}

---@type table<number, table<string, number>[]>
LIST_PARAM_LEGEND_DISPLAY = {
    [EnumGameGoal.QUICK] = {
        {index = 1, idx = 2, idz = 1},
        {index = 2, idx = 3, idz = 1},
        {index = 3, idx = 1, idz = 1},
    },
    [EnumGameGoal.STANDARD] = {
        {index = 3, idx = 1, idz = 1},
        {index = 4, idx = 2, idz = 1},
        {index = 5, idx = 3, idz = 1},
        {index = 6, idx = 1, idz = 2},
        {index = 7, idx = 2, idz = 2},
    }
}

GAME_BOARD_PATTERN = {
    origin = Vector(-5, 0.2, 0.2),
    dx =  4.90, dz = -5.50,
}

--Zones ------------------------------------------------------------------------------------
NAME_ZONE_LEGEND_DISPLAY = "zone_legend_display"
NAME_ZONE_ROLE_PICK = "zone_role_pick"

PARAM_SCRIPTING_TRIGGER_LEGEND = {
    type        = DEFAULT_SPAWN_TYPE_SCRIPTING_TRIGGER,
    rotation    = {0, 0, 0},
}
-- ref to game board (for legend display)
LIST_PARAM_SCRIPTING_LEGEND_DISPLAY = {
    [NAME_ZONE_LEGEND_DISPLAY] = {
        [KEYWORD_ZONE_DECK] = {
            position = {x=0, y=0.0, z=0},
            scale =  {x=17.50, y=1.00, z=16.60}
        }
    }
}

-- ref to game board (for player pick the role)
LIST_PARAM_SCRIPTING_ROLE_PICK = {
    [NAME_ZONE_ROLE_PICK] = {
        [KEYWORD_ZONE_DECK] = {
            position = {x=12.5, y=0.0, z=5.0,},
        }
    },
}

-- variant
GUID_GAME_BOARD = "ef690b"
GUID_MECHANISM_BOARD = "939566"
GUID_MECHANISM_BOARD_DLC03 = "049b23"