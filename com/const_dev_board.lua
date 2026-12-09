require("mock/default")
require("com/const")

-- DECKS CONST
PREFIX_MO_STD01 = "MO_STD01"
PREFIX_FO_STD01 = "FO_STD01"
PREFIX_DU_STD01 = "DU_STD01"
PREFIX_MA_STD01 = "MA_STD01"
PREFIX_MA_STD02 = "MA_STD02"
PREFIX_MA_DLC01 = "MA_DLC01"
PREFIX_MA_DLC02 = "MA_DLC02"
PREFIX_MA_DLC03 = "MA_DLC03"
PREFIX_CO_STD01 = "CO_STD01"
PREFIX_CO_STD02 = "CO_STD02"
PREFIX_CO_DLC01 = "CO_DLC01"
PREFIX_CO_DLC02 = "CO_DLC02"
PREFIX_CO_DLC03 = "CO_DLC03"
PREFIX_RO_INT01 = "RO_INT01"
PREFIX_RO_INT02 = "RO_INT02"
PREFIX_RO_INT03 = "RO_INT03"
PREFIX_RO_INF01 = "RO_INF01"
PREFIX_RO_INF02 = "RO_INF02"
PREFIX_RO_INF03 = "RO_INF03"
PREFIX_LG_STD01 = "LG_STD01"
PREFIX_AC_STD01 = "AC_STD01"
PREFIX_AC_STD02 = "AC_STD02"

DECK_LIST = {
    PREFIX_MO_STD01, PREFIX_FO_STD01, PREFIX_DU_STD01,
    PREFIX_MA_STD01, PREFIX_MA_STD02, PREFIX_MA_DLC01, PREFIX_MA_DLC02, PREFIX_MA_DLC03,
    PREFIX_CO_STD01, PREFIX_CO_STD02, PREFIX_CO_DLC01, PREFIX_CO_DLC02, PREFIX_CO_DLC03,
    PREFIX_RO_INT01, PREFIX_RO_INT02, PREFIX_RO_INT03,
    PREFIX_RO_INF01, PREFIX_RO_INF02, PREFIX_RO_INF03,
    PREFIX_LG_STD01, PREFIX_AC_STD01, PREFIX_AC_STD02,
}

DEV_DECK_REGISTRATION_DEBUG = false
DEV_DECK_REGISTRATION_DEBUG_PREFIX = PREFIX_CO_STD01

DECK_INFO = {
    -- Exploration ----------------------------------------------------
    [PREFIX_MO_STD01] = {
        "黄铁","黄铁","黄铁","水晶","水晶","水晶",
        "硫磺","硫磺","硫磺","黄铜","黄铜","石榴石",
        "石榴石","朱砂","朱砂","矽卡岩","黑玛瑙","黑曜石",
        "欧米伽","女神之泪","荧光藓","野蓝莓","高山杜鹃","剑棘花",
        "熔炉之芯","熔岩蛞蝓","岩鼠","山羊","豺","苍鹰",
    },
    [PREFIX_FO_STD01] = {
        "草木百合","草木百合","草木百合","红伞菇","红伞菇","红伞菇",
        "槲寄生","槲寄生","槲寄生","沐光葵","沐光葵","箭毒木",
        "箭毒木","狭影荚","狭影荚","含笑花","尸生草","接骨木",
        "古树新芽","幻影花","闪锌矿","黄玉","石膏","陨铁",
        "翡翠","蜂巢","狐狸","黄鹿","云豹","凶虎",
    },
    [PREFIX_DU_STD01] = {
        "史莱姆","史莱姆","史莱姆","暗影猫","暗影猫","暗影猫",
        "盲蛇","盲蛇","盲蛇","元素精灵","元素精灵","恐狼",
        "恐狼","巨蜥","巨蜥","梦魇","奇美拉","狮鹫",
        "炎龙","不朽之誓·哈米尔","曼德拉草","魔芋","幽毒菇","食人花",
        "水月镜花","锈铁","绿松石","夜明石","刚玉","水银",
    },

    -- Market ---------------------------------------------------------
    [PREFIX_MA_STD01] = {
         "风信子","颠茄","罂粟果","黄金","原牛",
         "水蛇","狍子","棕熊","角鲨","清仓处理",
         "货品更换","圣水","转换魔药","兴奋剂","短匕",
    },
    [PREFIX_MA_STD02] = {
         "薄荷","曼陀罗","罗勒","锆石","紫水晶",
         "橄榄石","秘银","猫眼石","鳄鱼","讨价还价",
         "稀缺资源","铁铲","铁剪","精制皮甲","时之沙漏",
    },
    [PREFIX_MA_DLC01] = {
         "石叶草","结晶虫","叶尾蜥","紫晶藤","龙鲮",
         "幽冥海葵","囤积居奇","商业直觉","雇佣小队","遗忘魔药",
         "工匠笔记","羊皮古卷","探险笔记","采集机巧","化身假面",
    },
[PREFIX_MA_DLC02] = {
         "天仙子","山楂","迷迭香","白银","鳕鱼",
         "河狸","野猪","驼鹿","剑鱼","奇货可居",
         "失而复得","心灵支配","回显魔药","头盔","命运之眼",
     },
    [PREFIX_MA_DLC03] = {
         "可可","血树","玉果","孔雀石","萤石",
         "红锑石","磁石","冰洲石","海象","蓝莲苦蜜",
         "供货名单","丰壤灵药","深岩驮兽","灵魂注能","律动核心",
     },

    -- Conventicle ----------------------------------------------------
    [PREFIX_CO_STD01] = {
         "情报购买","不胫而走","林野见闻","病中偶得","紧急行动",
         "躲避风头","通晓万物","命运骗徒","猎杀行动","毒箭",
         "营养液","地图工具","矿工手套","专业套装","洞察烟斗",
         "泉涌魔药","幻景法杖","无影披风","山之共鸣","水之奔流",
         "炎之呼啸","风之轻抚","强袭飓风","扭转乾坤","传送法阵",
         "熔炉重塑","超越虚空","沧海遗珠","赞助游说","全城搜捕",
    },
    [PREFIX_CO_STD02] = {
         "情报交换","隔墙有耳","酒桌谈资","道听途说","金融投资",
         "情报筛选","侦查小队","先遣军","幕后主使","矿镐",
         "水晶灯","护身符","占卜杖","启示者","体魄药剂",
         "骨爪魔杖","闪灵机关","一千零一夜","地之震荡","浪之激流",
         "火之燎燃","气之波动","大地孕育","凝冰成器","火力全开",
         "洪水审判","闪电霹雳","彼端奇闻","独家秘闻","全城封锁",
    },
    [PREFIX_CO_DLC01] = {
         "情报中介","后知后觉","荒野求生","非正规军","驯兽术",
         "精华萃取","厚积薄发","精益求精","恃强凌弱","智慧树",
         "沙之书","专利文书","奥术原理","双生魔杖","冥冥魔药",
         "幻梦之茧","魔鬼之契","神谕密诏","土之枯竭","雨之时节",
         "灼之地带","岚之轻语","生命汲取","迅风快斩","灵魂奇旅",
         "灵识吞灭","点石成金","开业酬宾","元素洪流","魔力凝滞",
    },
[PREFIX_CO_DLC02] = {
         "派遣园丁","派遣矿工","派遣护卫","派遣文书","万事通",
         "行会救济","从业培训","利滚利","认知革新","鼻烟",
         "蜜罐陷阱","骨制工具","羽毛笔","潘多拉魔盒","白女巫之祝",
         "诗之蜜酒","永恒之枪","魔龙之心","地脉残响","水润万物",
         "火力感应","风刃穿心","万川映影","焚心燃烬","乘风驭运",
         "魔偶行军","移形化影","福至心灵","强迫劳动","通货膨胀",
     },
    [PREFIX_CO_DLC03] = {
         "按兵不动","寻踪不辍","百折不挠","生生不息","风物互考",
         "无主清算","力挽狂澜","天选之人","历战之躯","登船斧",
         "聚光镜","黑火药","低语法杖","折光棱镜","万灵魔药",
         "獠牙号角","千面视界","异邦奇鉴","枯而复荣","浊而复清",
         "幽而复明","徐而复疾","岩土代行","狂涛暗涌","炽焰天劫",
         "海市蜃楼","追风逐电","雾海钩沉","往日之影","暗影无匿",
     },

    -- Role -----------------------------------------------------------
    [PREFIX_RO_INT01] = {
        "达维安，巨人杀手","盖尔曼，历战勇士","埃尔，铁与火","泽丽尔，树屋精灵","保罗与波娜，那对兄妹","凯瑟琳，完美主义",
        "希玛，狩魔不息","塔尔凡，漫游吟者","诺维，初生牛犊","夏洛克，独断专营","索兰，高山行者","菲莉斯，圣女垂怜"
    },
    [PREFIX_RO_INT02] = {
        "法师，王朝余烬","莱奥，命运之剑","艾尔弗里德，大展宏图","莱拉娜，丰饶祭祀","欧也妮，匠心独运","弗林特，栖身林原",
        "艾丽娅，驯鹰人","卡洛斯，万咒环身","凯，嗜赌成性","科林，石拳","芙蕾什塔，丝路行商","卡西姆，祸福一念",
        "“庸王”路易","“无面人”"
    },
    [PREFIX_RO_INT03] = {
        "爱德温，猩红梦魇", "荷莉，名门遗孤", "摩根，猎巫将军", "伊尔嘉，极境织晶", "卡萨尔，盲眼修士", "欧洛佩，绿野芳踪",
        "博里，疫境独行", "伊芙琳，星罗占影", "弗格斯，高地矿工", "瓦西里莎，与兽共舞", "玛琳娜，蛇骨猎人", "朱利安，未竟之脉"
    },
    [PREFIX_RO_INF01] = {
        "嗜血药剂","达维安的巨人杀手","卓越战技：诱敌深入","卓越战技：决胜一击","金刚铸魂","激昂澎湃",
        "活力药剂","润物无声","波娜的记账簿","冰火轮舞","优雅之舞","风之华舞",
        "弑魔者","万象法咒","漫游灵药","冒险奇谭","冒险启程","勤能补拙",
        "货品退换","垄断经营","爆破专家","山脊眺望","圣泉赐福","圣女祝祷",
    },
    [PREFIX_RO_INF02] = {
        "魔咒闪回","瞬灭","试剑真知","剑心·浪游","剑心·勇武","剑心·统领",
        "执政手腕","令行禁止","丰饶祈愿","虔敬花冠","独具匠心","勒菲弗巧械铺",
        "林地作业","林中小屋","鹰舍邂逅","万咒法典","法术研习","老千惯犯",
        "连战连胜","碎岩击","石锢千劫","以物易物","异域神灯","芝麻开门","铤而走险",
        "庸王自扰","千人千面","剥皮刀"
    },
    [PREFIX_RO_INF03] = {
        "血族转变", "嗜血猎手", "隐身斗篷", "唤灵魔石", "古老魔杖", "恶魔名单",
        "狩猎开幕", "晶脉共振", "石芯之缚", "聆听罪愆", "没香魔药", "走马观花",
        "孢子瘟疫", "林奈药剂", "群星之瞳", "塔罗预兆", "皮革手套", "废寝忘食",
        "歃血为盟", "契灵兽使", "海栏皮包", "惊涛拍岸", "标本匣", "寻宝罗盘",
    },

    -- Legend ---------------------------------------------------------
    [PREFIX_LG_STD01] = {
        "传奇：扬名立万","传奇：富甲一方","传奇：登峰造极","传奇：扬名立万","传奇：富甲一方","传奇：掌控元素",
        "传奇：脱胎换骨",
    },

    -- Accessory ------------------------------------------------------
    [PREFIX_AC_STD01] = {
        "烂草","足金","赐福圣水","魔偶","碎石","蜃景",
    },
    [PREFIX_AC_STD02] = {
        "雏鹰/矛隼", "波罗斯/玛格波罗斯", "波罗斯/玛格波罗斯"
    }
}

NAME_BOARD_DEVELOPMENT = "board_development"
NAME_ZONE_DEVELOPMENT = "zone_development"
NAME_CONTAINER_ACCESSORY_ROTTEN_GRASS = "container_accessory_rotten_grass"
NAME_CONTAINER_ACCESSORY_GOLD = "container_accessory_gold"
NAME_CONTAINER_ACCESSORY_GOLEM = "container_accessory_golem"
NAME_CONTAINER_ACCESSORY_MIRAGE = "container_accessory_mirage"

DEVELOPMENT_ZONE_DISPLAY_SLOT_SETUP = {
    -- 1st part
    [PREFIX_MO_STD01] = 1,
    [PREFIX_FO_STD01] = 2,
    [PREFIX_DU_STD01] = 3,
    [PREFIX_LG_STD01] = 4,
    -- 2nd part
    [PREFIX_MA_STD01] = 5,
    [PREFIX_MA_STD02] = 6,
    [PREFIX_MA_DLC01] = 7,
    [PREFIX_MA_DLC02] = 8,
    -- 3nd part
    [PREFIX_CO_STD01] = 9,
    [PREFIX_CO_STD02] = 10,
    [PREFIX_CO_DLC01] = 11,
    [PREFIX_CO_DLC02] = 12,
    -- 4rd part
    [PREFIX_RO_INT01] = 13,
    [PREFIX_RO_INT02] = 14,
    [PREFIX_RO_INT03] = 15,
    -- 5rd part
    [PREFIX_RO_INF01] = 17,
    [PREFIX_RO_INF02] = 18,
    [PREFIX_RO_INF03] = 19,
    -- 6th part
    [PREFIX_AC_STD01] = 21,
    [PREFIX_AC_STD02] = 22,
    [PREFIX_MA_DLC03] = 23,
    [PREFIX_CO_DLC03] = 24,
}

PARAM_DEV_BOARD_HEIGHT = 2.0

-- ref to dev board
LIST_PARAM_SCRIPTING_DEV_MODE = {
    [NAME_ZONE_DEVELOPMENT] = {
        [KEYWORD_ZONE_DISPLAY] = {
            position    = {x=-7.3, z=14.5, y=PARAM_DEV_BOARD_HEIGHT},
        },
        [KEYWORD_ZONE_DISPLAY_PATTERN] = {
            x_num=4, x_shift=4.9,
            z_num=6, z_shift=-5.60,
        },
    }
}

-- container setup
CONTAINER_REGISTER_DICT = {
    [NAME_CONTAINER_ACCESSORY_ROTTEN_GRASS] = {origin = EnumItemOrigin.DEV_DECK, prefix = PREFIX_AC_STD01, index = 1},
    [NAME_CONTAINER_ACCESSORY_GOLD]         = {origin = EnumItemOrigin.DEV_DECK, prefix = PREFIX_AC_STD01, index = 2},
    [NAME_CONTAINER_ACCESSORY_GOLEM]        = {origin = EnumItemOrigin.DEV_DECK, prefix = PREFIX_AC_STD01, index = 4},
    [NAME_CONTAINER_ACCESSORY_MIRAGE]       = {origin = EnumItemOrigin.DEV_DECK, prefix = PREFIX_AC_STD01, index = 6},
}

-- VAR
GUID_DEV_BOARD = "877790"
GUID_CONTAINER_ACCESSORY_ROTTEN_GRASS = "2d9f73"
GUID_CONTAINER_ACCESSORY_GOLD = "4e26c2"
GUID_CONTAINER_ACCESSORY_GOLEM = "238db5"
GUID_CONTAINER_ACCESSORY_MIRAGE = "06393e"