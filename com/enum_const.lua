require("com/enum")

__BUTTON_COLOR_DEFAULT = {1, 1, 1}
__BUTTON_COLOR_DISABLE = {0.5, 0.5, 0.5, 0.8}
__BUTTON_COLOR_RED = {1, 0.5, 0.5}
__BUTTON_COLOR_GREEN = {0.5, 1, 0.5}
__BUTTON_COLOR_YELLOW = {1, 1, 0.5}
__BUTTON_COLOR_PURPLE = {1, 0.5, 1}

__CARD_ROTATION_FACE_UP = Vector(0, 180, 0)
__CARD_ROTATION_FACE_DOWN = Vector(0, 180, 180)

---@class DevMode
---@field DEV number
---@field GUEST number
---@field __call(number): boolean
DevMode = Enum({ DEV = 1, GUEST = 2, })

---@class EnumDeckSet
---@field STD number
---@field DLC01 number
---@field DLC02 number
---@field DLC03 number
---@field __call(number): boolean
EnumDeckSet = Enum({ STD = 1, DLC01 = 2, DLC02 = 3, DLC03 = 4,})

---@class EnumGameGoal
---@field QUICK number
---@field STANDARD number
---@field __call(number): boolean
EnumGameGoal = Enum({QUICK = 1, STANDARD = 2,})

---@class EnumIsSolo
---@field NO number
---@field YES number
EnumIsSolo = Enum({NO = 1, YES = 2})

---@class EnumBPStrategy
---@field FREE number
---@field RANDOM number
---@field STANDARD number
---@field __call(number): boolean
EnumBPStrategy = Enum({FREE = 1, RANDOM = 2, STANDARD = 3})

---@class EnumRoleDifficulty
---@field EASY number
---@field NORMAL number
---@field HARD number
EnumRoleDifficulty = Enum({EASY = 1, NORMAL = 2, HARD = 3})

---@class EnumRolePreference
---@field NONE number show all roles
---@field NO_PREFERENCE number show no-preference roles
---@field GATHERING number show plant gathering roles
---@field HUNTING number show creature hunting roles
EnumRolePreference = Enum({NONE = 1, NO_PREFERENCE = 2, GATHERING = 3, HUNTING = 4})

---@class EnumDisplayBoardSort
---@field TIME number sort by time
---@field DIFFICULTY number sort by difficulty
EnumDisplayBoardSort = Enum({TIME = 1, DIFFICULTY = 2})

---@class EnumItemOrigin
---@field DEV_DECK number
---@field DEV_CONTAINER number
---@field DEV_CONTAINER_ITEM number
---@field __call(number): boolean
EnumItemOrigin = Enum({DEV_DECK = 1, DEV_CONTAINER = 2, DEV_CONTAINER_ITEM = 3})

---@class EnumCharacterMode
---@field NONE number
---@field BP number
---@field RANDOM number
---@field FREE number
---@field __call(number): boolean
EnumCharacterMode = Enum({NONE = 0, BP = 1, RANDOM = 2, FREE = 3})

---@class EnumWorld
---@field WORLD_A number
---@field WORLD_B number
---@field __call(number): boolean
EnumWorld = Enum({WORLD_A = 1, WORLD_B = 2})