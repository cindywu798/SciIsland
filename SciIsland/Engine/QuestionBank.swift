import Foundation

enum QuestionBank {
    static let grades: [ScienceGradeInfo] = [
        ScienceGradeInfo(
            id: 1,
            gradeLabel: LText("Grade 1", "一年级"),
            islandName: LText("Sprout & Senses Isle", "萌芽感官岛"),
            summary: LText("Living things · Seeds · Push & Pull", "生物特征 · 植物发芽 · 推力与拉力"),
            icon: "leaf.fill",
            primaryHex: 0x10B981,
            deepHex: 0x047857,
            softHex: 0xECFDF5
        ),
        ScienceGradeInfo(
            id: 2,
            gradeLabel: LText("Grade 2", "二年级"),
            islandName: LText("Matter & Magnet Isle", "物态磁力岛"),
            summary: LText("Solids/Liquids/Gas · Magnets · Food Chains", "固液气三态 · 磁极相吸 · 食物链"),
            icon: "atom",
            primaryHex: 0x0EA5E9,
            deepHex: 0x0369A1,
            softHex: 0xF0F9FF
        ),
        ScienceGradeInfo(
            id: 3,
            gradeLabel: LText("Grade 3", "三年级"),
            islandName: LText("Weather & Force Isle", "气象力学岛"),
            summary: LText("Water Cycle · Gravity & Friction · Levers", "水循环 · 重力与摩擦 · 杠杆机械"),
            icon: "cloud.sun.rain.fill",
            primaryHex: 0x0D9488,
            deepHex: 0x115E59,
            softHex: 0xF0FDFA
        ),
        ScienceGradeInfo(
            id: 4,
            gradeLabel: LText("Grade 4", "四年级"),
            islandName: LText("Energy & Circuit Isle", "能量电路岛"),
            summary: LText("Circuits · Prism & Light · Sound Waves", "串并联电路 · 折射三棱镜 · 声波振动"),
            icon: "bolt.fill",
            primaryHex: 0xF59E0B,
            deepHex: 0xB45309,
            softHex: 0xFFFBEB
        ),
        ScienceGradeInfo(
            id: 5,
            gradeLabel: LText("Grade 5", "五年级"),
            islandName: LText("Eco & Alchemy Isle", "生态炼金岛"),
            summary: LText("Photosynthesis · Acids & Bases · Earth Layers", "光合作用 · 酸碱 pH · 地球圈层"),
            icon: "flask.fill",
            primaryHex: 0xEC4899,
            deepHex: 0xBE185D,
            softHex: 0xFDF2F8
        ),
        ScienceGradeInfo(
            id: 6,
            gradeLabel: LText("Grade 6", "六年级"),
            islandName: LText("Cosmos & Future Isle", "星际工程岛"),
            summary: LText("Solar System · Moon Phases · Clean Energy", "太阳系轨道 · 月相变化 · 清洁能源"),
            icon: "sparkles",
            primaryHex: 0x4F46E5,
            deepHex: 0x3730A3,
            softHex: 0xEEF2FF
        )
    ]

    static let phSubstances: [PhSubstance] = [
        PhSubstance(
            id: "lemon",
            name: LText("Lemon Juice", "柠檬汁"),
            ph: 2.2,
            colorHex: 0xEF4444,
            note: LText("Strong natural citric acid turns indicator bright red.", "富含柠檬酸，呈强酸性，使指示剂变红。")
        ),
        PhSubstance(
            id: "vinegar",
            name: LText("Vinegar", "食醋"),
            ph: 3.1,
            colorHex: 0xF97316,
            note: LText("Acetic acid reacts fizzily with baking soda!", "含醋酸呈酸性，遇到小苏打会产生大量二氧化碳气泡！")
        ),
        PhSubstance(
            id: "milk",
            name: LText("Fresh Milk", "鲜牛奶"),
            ph: 6.5,
            colorHex: 0x84CC16,
            note: LText("Very slightly acidic — almost neutral on the pH scale.", "极弱酸性，非常接近中性。")
        ),
        PhSubstance(
            id: "water",
            name: LText("Pure Water", "纯净水"),
            ph: 7.0,
            colorHex: 0x10B981,
            note: LText("Perfectly neutral (pH 7) — neither acid nor base.", "标准中性（pH 7），指示剂呈现清澈翠绿色。")
        ),
        PhSubstance(
            id: "bakingSoda",
            name: LText("Baking Soda", "小苏打水"),
            ph: 8.6,
            colorHex: 0x0EA5E9,
            note: LText("Mild alkaline solution used to neutralize acids.", "弱碱性溶液，常用来中和酸性物质。")
        ),
        PhSubstance(
            id: "soap",
            name: LText("Soapy Water", "肥皂水"),
            ph: 10.2,
            colorHex: 0x6366F1,
            note: LText("Alkaline base feels slippery and turns indicator indigo-violet.", "较强碱性，摸起来滑滑的，使指示剂呈靛紫色。")
        )
    ]

    static let planets: [PlanetFact] = [
        PlanetFact(
            id: "mercury",
            name: LText("Mercury", "水星"),
            orbitRadiusFraction: 0.20,
            size: 7,
            angularSpeed: 2.3,
            colorHex: 0x94A3B8,
            hasRings: false,
            distanceAU: "0.39 AU",
            gravityRatio: "0.38g",
            funFact: LText("Closest planet to the Sun; one year lasts only 88 Earth days!", "离太阳最近的行星，公转一年只要 88 个地球日！")
        ),
        PlanetFact(
            id: "venus",
            name: LText("Venus", "金星"),
            orbitRadiusFraction: 0.29,
            size: 10,
            angularSpeed: 1.7,
            colorHex: 0xF59E0B,
            hasRings: false,
            distanceAU: "0.72 AU",
            gravityRatio: "0.90g",
            funFact: LText("Thick CO₂ clouds make Venus the hottest planet and it spins backward!", "浓厚的二氧化碳温室效应让金星最炙热，而且它是自东向西逆向自转！")
        ),
        PlanetFact(
            id: "earth",
            name: LText("Earth", "地球"),
            orbitRadiusFraction: 0.39,
            size: 11,
            angularSpeed: 1.35,
            colorHex: 0x0EA5E9,
            hasRings: false,
            distanceAU: "1.00 AU",
            gravityRatio: "1.00g",
            funFact: LText("Located in the habitable Goldilocks Zone with abundant liquid water.", "位于宜居带内，拥有液态海洋、保护磁场与富含氧气的大气层。")
        ),
        PlanetFact(
            id: "mars",
            name: LText("Mars", "火星"),
            orbitRadiusFraction: 0.49,
            size: 9,
            angularSpeed: 1.05,
            colorHex: 0xEF4444,
            hasRings: false,
            distanceAU: "1.52 AU",
            gravityRatio: "0.38g",
            funFact: LText("Iron oxide dust paints Mars red; home to Olympus Mons, the tallest volcano.", "表面富含氧化铁呈铁锈红色，拥有太阳系最高火山奥林帕斯山。")
        ),
        PlanetFact(
            id: "jupiter",
            name: LText("Jupiter", "木星"),
            orbitRadiusFraction: 0.63,
            size: 18,
            angularSpeed: 0.72,
            colorHex: 0xD97706,
            hasRings: false,
            distanceAU: "5.20 AU",
            gravityRatio: "2.53g",
            funFact: LText("Largest gas giant — its Great Red Spot storm is wider than Earth!", "太阳系体积与质量最大的气态巨行星，大红斑风暴比地球还大！")
        ),
        PlanetFact(
            id: "saturn",
            name: LText("Saturn", "土星"),
            orbitRadiusFraction: 0.76,
            size: 15,
            angularSpeed: 0.54,
            colorHex: 0xEAB308,
            hasRings: true,
            distanceAU: "9.58 AU",
            gravityRatio: "1.07g",
            funFact: LText("Iconic ice-and-rock rings! Its average density is lower than water.", "拥有璀璨的冰岩光环，而且平均密度比水还小！")
        ),
        PlanetFact(
            id: "uranus",
            name: LText("Uranus", "天王星"),
            orbitRadiusFraction: 0.87,
            size: 12,
            angularSpeed: 0.38,
            colorHex: 0x22D3EE,
            hasRings: false,
            distanceAU: "19.2 AU",
            gravityRatio: "0.89g",
            funFact: LText("Tilted 98° on its side — it literally rolls around the Sun!", "自转轴倾斜高达 98°，几乎像滚球一样“躺着”绕太阳公转！")
        ),
        PlanetFact(
            id: "neptune",
            name: LText("Neptune", "海王星"),
            orbitRadiusFraction: 0.96,
            size: 12,
            angularSpeed: 0.28,
            colorHex: 0x3B82F6,
            hasRings: false,
            distanceAU: "30.1 AU",
            gravityRatio: "1.14g",
            funFact: LText("Supersonic methane winds whip across deep blue Neptune at 2,000 km/h.", "蓝色冰巨星，大气风暴风速可达每小时 2000 公里，是太阳系最强风暴。")
        )
    ]

    static let badges: [ScienceBadge] = [
        ScienceBadge(id: "first_step", title: LText("First Discovery", "初次探索"), subtitle: LText("Complete 1 science mission", "完成首个科学任务"), icon: "sparkles", colorHex: 0x10B981),
        ScienceBadge(id: "lab_starter", title: LText("Junior Scientist", "见习实验员"), subtitle: LText("Complete 2 virtual labs", "完成 2 个互动虚拟实验"), icon: "flask.fill", colorHex: 0x0D9488),
        ScienceBadge(id: "lab_master", title: LText("Master Inventor", "全能实验室大师"), subtitle: LText("Complete all 5 virtual labs", "通关全部 5 座虚拟实验室"), icon: "atom", colorHex: 0x4F46E5),
        ScienceBadge(id: "star_15", title: LText("Star Collector", "星辉收集者"), subtitle: LText("Earn 15 mission stars", "累计获得 15 颗闯关星星"), icon: "star.fill", colorHex: 0xF59E0B),
        ScienceBadge(id: "star_45", title: LText("Island Scholar", "科学岛学者"), subtitle: LText("Earn 45 mission stars", "累计获得 45 颗闯关星星"), icon: "graduationcap.fill", colorHex: 0xEC4899),
        ScienceBadge(id: "sprint_10", title: LText("Lightning Mind", "闪电科学脑"), subtitle: LText("Score 10+ in 60s Sprint", "60 秒闪电擂台答对 10 题以上"), icon: "bolt.fill", colorHex: 0xF97316),
        ScienceBadge(id: "streak_3", title: LText("Curious Habit", "每日好奇心"), subtitle: LText("Reach a 3-day streak", "连续 3 天登录探索科学"), icon: "flame.fill", colorHex: 0xEF4444),
        ScienceBadge(id: "owl_evolve", title: LText("Owl Mentor", "奇奇进化师"), subtitle: LText("Evolve Nova past Stage 2", "陪伴猫头鹰奇奇进化至 3 阶以上"), icon: "bird.fill", colorHex: 0x8B5CF6),
        ScienceBadge(id: "physics_pro", title: LText("Force Whisperer", "力学小达人"), subtitle: LText("Answer 10 Physics questions right", "答对 10 道物理与力学题"), icon: "scalemass.fill", colorHex: 0xD97706),
        ScienceBadge(id: "chem_pro", title: LText("Matter Alchemist", "物质炼金师"), subtitle: LText("Answer 8 Chemistry questions right", "答对 8 道物态与化学题"), icon: "testtube.2", colorHex: 0x14B8A6),
        ScienceBadge(id: "bio_pro", title: LText("Nature Guardian", "自然守护者"), subtitle: LText("Answer 8 Biology questions right", "答对 8 道生命科学题"), icon: "leaf.fill", colorHex: 0x22C55E),
        ScienceBadge(id: "cosmos_pro", title: LText("Star Navigator", "星海领航员"), subtitle: LText("Answer 8 Cosmos questions right", "答对 8 道地球与宇宙题"), icon: "moon.stars.fill", colorHex: 0x6366F1)
    ]

    // MARK: - Curated Bilingual Question Bank (Grades 1–6)

    static let grade1Questions: [ScienceQuestion] = [
        ScienceQuestion(
            id: "g1_u0_q1", grade: 1, unitIndex: 0, domain: .biology,
            prompt: LText("Which one is a living thing that grows and needs water?", "下面哪一个是会生长、需要水分的生物？"),
            options: [LText("A sunflower", "向日葵"), LText("A smooth pebble", "光滑的鹅卵石"), LText("A toy robot", "玩具机器人"), LText("A glass cup", "玻璃杯")],
            correctIndex: 0,
            hint: LText("Living things grow, breathe, and make new offspring.", "生物会生长、呼吸、需要营养并繁殖后代。"),
            explanation: LText("A sunflower is a living plant: it drinks water, uses sunlight to grow, and produces seeds.", "向日葵是有生命的植物，它需要水分和阳光才能生长并结出种子。"),
            visualAid: .seedSprout, visualParam: 2
        ),
        ScienceQuestion(
            id: "g1_u0_q2", grade: 1, unitIndex: 0, domain: .biology,
            prompt: LText("Which part of a plant absorbs water from the soil?", "植物的哪一个部位负责从土壤里吸收水分？"),
            options: [LText("Roots", "根"), LText("Petals", "花瓣"), LText("Seeds", "种子"), LText("Thorns", "刺")],
            correctIndex: 0,
            hint: LText("Look underground beneath the stem!", "看看埋在泥土下面的部分！"),
            explanation: LText("Roots anchor the plant in soil and soak up water and minerals like tiny straws.", "植物的根深深扎在土壤里，像无数细小的吸管一样吸收水分和矿物质。"),
            visualAid: .seedSprout, visualParam: 1
        ),
        ScienceQuestion(
            id: "g1_u0_q3", grade: 1, unitIndex: 0, domain: .biology,
            prompt: LText("What three basics help a bean seed sprout?", "一颗豆子萌发成嫩芽最需要哪三种基本条件？"),
            options: [LText("Water, warmth, and air", "水分、适宜温度和空气"), LText("Ice, glue, and music", "冰块、胶水和音乐"), LText("Sand, salt, and darkness", "沙子、盐和冰冻"), LText("Only paint", "只需要涂上颜料")],
            correctIndex: 0,
            hint: LText("Think about warm spring rain soaking into loose soil.", "想想春天温暖的细雨淋在疏松的泥土上！"),
            explanation: LText("Seeds awaken with water, oxygen from air, and a suitable warm temperature.", "种子萌发需要充足的水分、空气中的氧气以及适宜的温度。"),
            visualAid: .seedSprout, visualParam: 0
        ),
        ScienceQuestion(
            id: "g1_u1_q1", grade: 1, unitIndex: 1, domain: .biology,
            prompt: LText("Which sense organ detects vibrations in the air as sound?", "我们身体的哪一个感官负责感知空气振动并听见声音？"),
            options: [LText("Ears", "耳朵"), LText("Nose", "鼻子"), LText("Tongue", "舌头"), LText("Fingernails", "指甲")],
            correctIndex: 0,
            hint: LText("Your eardrum vibrates when music plays.", "听音乐时，耳膜会跟着声波轻轻振动。"),
            explanation: LText("Sound waves enter the ear and vibrate the eardrum so your brain hears melodies and voices.", "声波进入耳朵并引起鼓膜振动，再由神经传给大脑，我们就听见了声音。"),
            visualAid: .soundWave, visualParam: 1
        ),
        ScienceQuestion(
            id: "g1_u1_q2", grade: 1, unitIndex: 1, domain: .biology,
            prompt: LText("Why do green leaves spread out wide toward the sky?", "为什么植物的绿叶常常向着天空宽宽地舒展开？"),
            options: [LText("To catch more sunlight", "为了吸收更多阳光"), LText("To hide from birds", "为了躲避小鸟"), LText("To make loud noises", "为了发出响声"), LText("To dig deeper holes", "为了往地下挖洞")],
            correctIndex: 0,
            hint: LText("Leaves act like tiny solar panels for the plant.", "叶子就像植物的天然太阳能板！"),
            explanation: LText("Broad green leaves capture sunlight to make food for the plant.", "宽大的绿叶能最大化捕捉阳光，为植物制造生长所需的养分。"),
            visualAid: .photosynthesis, visualParam: 1
        ),
        ScienceQuestion(
            id: "g1_u1_q3", grade: 1, unitIndex: 1, domain: .biology,
            prompt: LText("Which animal hatches from an egg?", "下面哪种动物是从卵（蛋）里孵化出来的？"),
            options: [LText("Sea turtle", "海龟"), LText("Puppy", "小狗"), LText("Kitten", "小猫"), LText("Dolphin", "海豚")],
            correctIndex: 0,
            hint: LText("Reptiles and birds lay eggs; mammals give live birth.", "爬行动物和鸟类大多是卵生，小狗小猫属于胎生哺乳动物。"),
            explanation: LText("Sea turtles bury eggs in warm beach sand, and baby hatchlings crawl to the ocean.", "海龟会在温暖的沙滩挖坑产卵，小海龟破壳后会奔向大海。"),
            visualAid: .foodChain, visualParam: 0
        ),
        ScienceQuestion(
            id: "g1_u2_q1", grade: 1, unitIndex: 2, domain: .physics,
            prompt: LText("When you kick a soccer ball forward, what kind of force are you using?", "当你把足球向前踢出去时，你对球施加了什么力？"),
            options: [LText("A push", "推力"), LText("A pull", "拉力"), LText("Magnetic attraction", "磁力"), LText("Evaporation", "蒸发")],
            correctIndex: 0,
            hint: LText("Does the ball move away from you or toward you?", "球是远离你运动，还是靠近你运动？"),
            explanation: LText("A push moves an object away from you; a pull brings it closer.", "使物体远离自己的力叫推力，使物体靠近自己的力叫拉力。"),
            visualAid: .leverBalance, visualParam: 1
        ),
        ScienceQuestion(
            id: "g1_u2_q2", grade: 1, unitIndex: 2, domain: .physics,
            prompt: LText("Which action uses a PULL force?", "下面哪个动作主要用到了“拉力”？"),
            options: [LText("Opening a drawer toward yourself", "把抽屉往自己这边拉开"), LText("Pressing an elevator button", "按下电梯按钮"), LText("Closing a refrigerator door", "推上冰箱门"), LText("Bouncing a basketball down", "把篮球往下拍")],
            correctIndex: 0,
            hint: LText("Pulling brings something closer to your body.", "拉力会把物体拉向自己。"),
            explanation: LText("Pulling a drawer handle draws it toward you using a pulling force.", "用手拉抽屉把手使抽屉向身体方向移动，这就是典型的拉力。"),
            visualAid: .leverBalance, visualParam: 0
        ),
        ScienceQuestion(
            id: "g1_u2_q3", grade: 1, unitIndex: 2, domain: .physics,
            prompt: LText("If you push a toy car harder on a smooth floor, what happens?", "在光滑的地板上，如果你用更大的力推玩具小车，会发生什么？"),
            options: [LText("It rolls faster and farther", "它滚得更快、更远"), LText("It shrinks smaller", "它会变小"), LText("It turns into liquid", "它会变成液体"), LText("It floats to the ceiling", "它会飞到天花板")],
            correctIndex: 0,
            hint: LText("Stronger force produces a bigger change in motion!", "推力越大，物体运动状态改变越明显。"),
            explanation: LText("A stronger push gives the car more speed and kinetic energy, so it travels farther.", "更大的推力赋予小车更高的初速度与动能，因此它跑得更快更远。"),
            visualAid: .leverBalance, visualParam: 2
        )
    ]

    static let grade2Questions: [ScienceQuestion] = [
        ScienceQuestion(
            id: "g2_u0_q1", grade: 2, unitIndex: 0, domain: .chemistry,
            prompt: LText("Which state of matter keeps its own fixed shape without a container?", "哪一种物态不需要容器也能保持自己固定的形状？"),
            options: [LText("Solid", "固体"), LText("Liquid", "液体"), LText("Gas", "气体"), LText("Steam", "水蒸气")],
            correctIndex: 0,
            hint: LText("Think of an ice cube versus poured juice.", "想想冰块和倒出来的果汁的区别。"),
            explanation: LText("Particles in a solid are locked closely together, giving solids a fixed shape and volume.", "固体内部微粒排列紧密且位置固定，所以拥有固定的形状和体积。"),
            visualAid: .statesOfMatter, visualParam: 0
        ),
        ScienceQuestion(
            id: "g2_u0_q2", grade: 2, unitIndex: 0, domain: .chemistry,
            prompt: LText("What happens when liquid water is cooled to 0°C (32°F)?", "当液态水冷却到 0°C 时会发生什么变化？"),
            options: [LText("It freezes into solid ice", "凝固成固态的冰"), LText("It boils into steam", "沸腾成水蒸气"), LText("It becomes magnetic", "变成磁铁"), LText("It disappears forever", "永远消失")],
            correctIndex: 0,
            hint: LText("0°C is water's freezing point!", "0°C 是标准大气压下水的冰点！"),
            explanation: LText("At 0°C water molecules slow down and lock into a crystalline solid structure called ice.", "在 0°C 时，水分子运动减慢并整齐排列成晶体结构，由液态凝固为固态冰。"),
            visualAid: .statesOfMatter, visualParam: 0
        ),
        ScienceQuestion(
            id: "g2_u0_q3", grade: 2, unitIndex: 0, domain: .chemistry,
            prompt: LText("Why can we smell freshly baked cookies from across the kitchen?", "为什么隔着整个厨房也能闻到刚烤好的饼干香味？"),
            options: [LText("Gas particles spread through the air", "气体分子会在空气中自由扩散"), LText("Solid cookies fly through walls", "固体饼干穿过了墙壁"), LText("Magnets pull the smell", "磁铁吸住了香味"), LText("Gravity pushes smells upward", "重力把气味推上去了")],
            correctIndex: 0,
            hint: LText("Gases expand to fill all the space available!", "气体没有固定形状，分子会四处快速扩散。"),
            explanation: LText("Aroma molecules float as a gas and diffuse rapidly through the kitchen air to your nose.", "饼干的香气以气体分子形式在空气中不断无规则运动并扩散，最终飘进鼻子。"),
            visualAid: .statesOfMatter, visualParam: 2
        ),
        ScienceQuestion(
            id: "g2_u1_q1", grade: 2, unitIndex: 1, domain: .physics,
            prompt: LText("What happens when you bring two North (N) magnet poles close together?", "把两块磁铁的北极（N 极）互相靠近时会发生什么？"),
            options: [LText("They repel (push apart)", "同极相斥（互相推开）"), LText("They snap tightly together", "紧紧吸在一起"), LText("They melt into water", "融化成水"), LText("They lose all color", "失去颜色")],
            correctIndex: 0,
            hint: LText("Remember: like poles repel, opposite poles attract!", "口诀：同极相斥，异极相吸！"),
            explanation: LText("Two matching magnetic poles (N-N or S-S) always push away from each other.", "磁铁的相同磁极（N-N 或 S-S）靠近时会产生排斥力。"),
            visualAid: .magnetPoles, visualParam: 1
        ),
        ScienceQuestion(
            id: "g2_u1_q2", grade: 2, unitIndex: 1, domain: .physics,
            prompt: LText("Which object will a bar magnet strongly attract?", "条形磁铁能牢牢吸住下面哪一件物品？"),
            options: [LText("A steel paperclip", "钢铁回形针"), LText("A wooden pencil", "木头铅笔"), LText("A plastic ruler", "塑料尺子"), LText("A rubber eraser", "橡皮擦")],
            correctIndex: 0,
            hint: LText("Magnets attract iron, steel, nickel, and cobalt.", "磁铁能吸引铁、钢、镍、钴等铁磁性金属。"),
            explanation: LText("Steel contains iron, which responds strongly to magnetic fields.", "回形针由含铁的钢丝制成，因此会被磁铁牢牢吸引。"),
            visualAid: .magnetPoles, visualParam: 0
        ),
        ScienceQuestion(
            id: "g2_u1_q3", grade: 2, unitIndex: 1, domain: .physics,
            prompt: LText("Why does a compass needle always point roughly North-South?", "为什么指南针的磁针静止时总是指向南北方向？"),
            options: [LText("Earth acts like a giant magnet", "地球本身就像一块巨大的磁铁"), LText("Wind blows the needle", "风把指针吹向北方"), LText("The Moon pulls it north", "月亮把它拉向北方"), LText("Only cold air lives north", "因为北方空气比较冷")],
            correctIndex: 0,
            hint: LText("Earth has its own invisible magnetic field!", "地球周围存在着巨大的地磁场。"),
            explanation: LText("Earth's core generates a global magnetic field that aligns freely spinning compass needles.", "地球内部产生强大的地磁场，指南针的小磁针受地磁场作用总是指向南北。"),
            visualAid: .magnetPoles, visualParam: 0
        ),
        ScienceQuestion(
            id: "g2_u2_q1", grade: 2, unitIndex: 2, domain: .biology,
            prompt: LText("In a meadow food chain: Grass → Rabbit → Fox. Which one is the producer?", "在草原食物链“青草 → 兔子 → 狐狸”中，谁是生产者？"),
            options: [LText("Grass", "青草"), LText("Rabbit", "兔子"), LText("Fox", "狐狸"), LText("A rock", "石头")],
            correctIndex: 0,
            hint: LText("Producers make their own food using sunlight!", "生产者能利用阳光自己制造营养！"),
            explanation: LText("Green plants like grass are producers at the base of almost every land food chain.", "绿色植物（如青草）能通过光合作用自己制造有机物，是食物链起点的生产者。"),
            visualAid: .foodChain, visualParam: 0
        ),
        ScienceQuestion(
            id: "g2_u2_q2", grade: 2, unitIndex: 2, domain: .biology,
            prompt: LText("What does an arrow (→) in a food chain represent?", "食物链里的箭头（→）代表什么含义？"),
            options: [LText("The direction energy flows", "能量的流动方向（被谁吃）"), LText("Who runs faster", "谁跑得更快"), LText("Who is louder", "谁叫得更响"), LText("Where animals sleep", "动物睡觉的地方")],
            correctIndex: 0,
            hint: LText("Grass → Rabbit means energy moves from grass into the rabbit.", "青草 → 兔子表示能量从青草流向了吃草的兔子。"),
            explanation: LText("Arrows always point from the organism being eaten toward the eater, showing energy transfer.", "食物链箭头总是由被吃者指向吃者，代表食物中的能量逐级传递。"),
            visualAid: .foodChain, visualParam: 1
        ),
        ScienceQuestion(
            id: "g2_u2_q3", grade: 2, unitIndex: 2, domain: .biology,
            prompt: LText("Why do polar bears have thick white fur and a layer of fat?", "为什么北极熊拥有厚厚的白毛和皮下脂肪层？"),
            options: [LText("For warmth and snow camouflage", "为了抵御严寒并在雪地伪装"), LText("To fly across oceans", "为了飞越海洋"), LText("To stay cool in deserts", "为了在沙漠里降温"), LText("To glow at night", "为了在夜里发光")],
            correctIndex: 0,
            hint: LText("Think about surviving in the freezing Arctic snow.", "想想在冰天雪地的北极生存最需要什么！"),
            explanation: LText("Thick fur and blubber trap body heat, while white fur blends into snow and ice.", "厚实的毛发和脂肪能高效锁住体温，白色毛皮还能在冰原上实现保护色伪装。"),
            visualAid: .foodChain, visualParam: 2
        )
    ]

    static let grade3Questions: [ScienceQuestion] = [
        ScienceQuestion(
            id: "g3_u0_q1", grade: 3, unitIndex: 0, domain: .earthSpace,
            prompt: LText("When sunlight heats ocean water and turns it into invisible vapor rising up, what is that step called?", "阳光加热海水，使液态水变成看不见的水蒸气升上天空，这叫什么过程？"),
            options: [LText("Evaporation", "蒸发"), LText("Precipitation", "降水"), LText("Freezing", "凝固"), LText("Erosion", "侵蚀")],
            correctIndex: 0,
            hint: LText("Liquid water escapes into the air as water vapor.", "液态水吸热变成气态水蒸气跑到空中。"),
            explanation: LText("Solar heat powers evaporation, lifting water vapor from lakes and oceans into the atmosphere.", "太阳辐射提供热能，使江河湖海的水不断蒸发进入大气层。"),
            visualAid: .waterCycle, visualParam: 0
        ),
        ScienceQuestion(
            id: "g3_u0_q2", grade: 3, unitIndex: 0, domain: .earthSpace,
            prompt: LText("How do fluffy clouds form high in the cool sky?", "高空中蓬松的白云是如何形成的？"),
            options: [LText("Water vapor cools and condenses into tiny droplets", "水蒸气遇冷凝结成无数小水滴或冰晶"), LText("Cotton falls from airplanes", "飞机撒下的棉花"), LText("Smoke rises from oceans", "海水着火冒烟"), LText("Stars shrink into foam", "星星缩小变成了泡沫")],
            correctIndex: 0,
            hint: LText("It is the same process that fogs up a cold glass of juice!", "和冰饮料杯外壁出现水珠的原理一样——凝结！"),
            explanation: LText("Condensation turns cooling water vapor into billions of microscopic water droplets or ice crystals that form clouds.", "水蒸气升到寒冷高空遇冷凝结成亿万颗微小的液滴或冰晶，聚集在一起就成了云。"),
            visualAid: .waterCycle, visualParam: 1
        ),
        ScienceQuestion(
            id: "g3_u0_q3", grade: 3, unitIndex: 0, domain: .earthSpace,
            prompt: LText("Rain, snow, sleet, and hail falling back to Earth are all forms of:", "雨、雪、雨夹雪和冰雹落回地面，统称为什么？"),
            options: [LText("Precipitation", "降水"), LText("Condensation", "凝结"), LText("Photosynthesis", "光合作用"), LText("Magnetism", "磁化")],
            correctIndex: 0,
            hint: LText("When cloud droplets grow too heavy, gravity pulls them down.", "当云中小水滴聚得太重、空气托不住时，就会落回地面。"),
            explanation: LText("Precipitation completes the sky-to-land loop of the water cycle.", "降水将大气中的水重新送回陆地与海洋，完成水循环闭环。"),
            visualAid: .waterCycle, visualParam: 2
        ),
        ScienceQuestion(
            id: "g3_u1_q1", grade: 3, unitIndex: 1, domain: .physics,
            prompt: LText("Why do sports shoes have grooved rubber soles instead of smooth glass?", "为什么运动鞋的鞋底要做成带花纹的橡胶，而不是光滑的玻璃？"),
            options: [LText("To increase friction so you don't slip", "增大摩擦力，防止跑步打滑"), LText("To reduce gravity", "减少地球引力"), LText("To conduct electricity", "为了导电"), LText("To make shoes heavier", "单纯为了更重")],
            correctIndex: 0,
            hint: LText("Rough surfaces grip the ground better.", "粗糙凹凸的表面抓地力更强。"),
            explanation: LText("Rubber tread increases friction between your shoe and the ground for safe running and stopping.", "橡胶鞋底的花纹增大了接触面粗糙程度，从而增大静摩擦，防止摔倒。"),
            visualAid: .leverBalance, visualParam: 1
        ),
        ScienceQuestion(
            id: "g3_u1_q2", grade: 3, unitIndex: 1, domain: .physics,
            prompt: LText("What invisible force pulls a dropped apple straight toward Earth?", "是什么看不见的力把松手后的苹果笔直拉向地面？"),
            options: [LText("Gravity", "重力（地球引力）"), LText("Static electricity", "静电"), LText("Buoyancy", "浮力"), LText("Sound waves", "声波")],
            correctIndex: 0,
            hint: LText("Isaac Newton famously studied this universal pull!", "牛顿正是从苹果落地思考出了这种力！"),
            explanation: LText("Earth's gravity pulls all objects with mass toward the center of the planet.", "地球对周围一切有质量的物体都有万有引力，表现为向下的重力。"),
            visualAid: .solarOrbit, visualParam: 1
        ),
        ScienceQuestion(
            id: "g3_u1_q3", grade: 3, unitIndex: 1, domain: .physics,
            prompt: LText("Why does rubbing your hands briskly together make them feel warm?", "冬天用力搓手为什么会让双手暖和起来？"),
            options: [LText("Friction turns motion energy into heat", "摩擦把机械动能转化成了热能"), LText("Hands create sunlight", "双手会发出阳光"), LText("Air freezes between hands", "手心空气结冰了"), LText("Blood turns into steam", "血液沸腾了")],
            correctIndex: 0,
            hint: LText("Rubbing creates friction between your palms.", "手掌互相摩擦会产生热量。"),
            explanation: LText("Friction opposes sliding motion and converts kinetic energy directly into thermal energy (heat).", "克服摩擦力做功会将运动的机械能直接转化为热能，所以双手迅速变暖。"),
            visualAid: .statesOfMatter, visualParam: 1
        ),
        ScienceQuestion(
            id: "g3_u2_q1", grade: 3, unitIndex: 2, domain: .physics,
            prompt: LText("On a seesaw, a 2 kg weight sits 3 m from the center. Where should a 3 kg weight sit on the other side to balance?", "翘翘板左边距支点 3 米处放 2 千克重物，右边放 3 千克重物应放在距支点几米处才能平衡？"),
            options: [LText("2 meters", "2 米"), LText("3 meters", "3 米"), LText("5 meters", "5 米"), LText("1 meter", "1 米")],
            correctIndex: 0,
            hint: LText("Torque = Weight × Distance. Left side is 2 × 3 = 6!", "力矩平衡公式：重物 × 距离。左边是 2 × 3 = 6！"),
            explanation: LText("2 kg × 3 m = 6, so on the right side 3 kg × 2 m = 6 balances the lever perfectly!", "左边力矩 2×3 = 6，右边 3×2 = 6，两端力矩相等时杠杆精准平衡！"),
            visualAid: .leverBalance, visualParam: 0
        ),
        ScienceQuestion(
            id: "g3_u2_q2", grade: 3, unitIndex: 2, domain: .physics,
            prompt: LText("To lift a heavy boulder more easily with a crowbar, where should you place the fulcrum?", "用撬棍撬起大石头时，把支点放在哪里最省力？"),
            options: [LText("Closer to the heavy boulder", "尽量靠近大石头（重物端）"), LText("Closer to your hands", "靠近自己手握的一端"), LText("Off the lever completely", "完全移出杠杆"), LText("Position does not matter", "放哪里都一样")],
            correctIndex: 0,
            hint: LText("A longer effort arm multiplies your pushing force!", "动力臂越长、阻力臂越短，杠杆就越省力！"),
            explanation: LText("Placing the fulcrum close to the load creates a long effort arm, multiplying your lifting force.", "支点靠近重物会使动力臂远大于阻力臂，从而用很小的力就能撬起大石头。"),
            visualAid: .leverBalance, visualParam: 2
        ),
        ScienceQuestion(
            id: "g3_u2_q3", grade: 3, unitIndex: 2, domain: .physics,
            prompt: LText("Which everyday tool is a classic simple machine lever?", "下面哪种日常工具是经典的省力杠杆？"),
            options: [LText("A bottle opener", "开瓶器"), LText("A glass marble", "玻璃弹珠"), LText("A cotton towel", "棉毛巾"), LText("A paper sticker", "贴纸")],
            correctIndex: 0,
            hint: LText("Look for a rigid bar pivoting around a fixed fulcrum point.", "找一个绕着支点转动、能放大手部力量的硬杆工具。"),
            explanation: LText("A bottle opener pivots on the cap edge as a fulcrum so your long handle lifts the cap effortlessly.", "开瓶器以瓶盖顶边为支点，利用长柄放大撬动力，是典型的省力杠杆。"),
            visualAid: .leverBalance, visualParam: 0
        )
    ]

    static let grade4Questions: [ScienceQuestion] = [
        ScienceQuestion(
            id: "g4_u0_q1", grade: 4, unitIndex: 0, domain: .physics,
            prompt: LText("For a flashlight bulb to light up, the electric circuit must be:", "要让小灯泡亮起来，电路必须满足什么条件？"),
            options: [LText("A complete closed loop", "形成完整的闭合回路"), LText("Broken in the middle", "在中间断开"), LText("Made entirely of plastic", "全部用塑料连接"), LText("Missing a power source", "不需要电池电源")],
            correctIndex: 0,
            hint: LText("Electrons need an unbroken highway from battery to bulb and back!", "电流需要从电池正极出发，经过灯泡，再完整流回负极。"),
            explanation: LText("Electric current only flows continuously around a closed conducting loop with a power source.", "只有当电源、导线和用电器组成完整闭合通路时，电流才能持续流过点亮灯泡。"),
            visualAid: .electricCircuit, visualParam: 1
        ),
        ScienceQuestion(
            id: "g4_u0_q2", grade: 4, unitIndex: 0, domain: .physics,
            prompt: LText("Which material is a strong electrical conductor?", "下面哪种材料是优良的电导体？"),
            options: [LText("Copper wire", "铜导线"), LText("Rubber eraser", "橡皮擦"), LText("Dry wooden ruler", "干燥木尺"), LText("Glass rod", "玻璃棒")],
            correctIndex: 0,
            hint: LText("Peek inside real charging cables — what shiny metal carries electricity?", "想想充电线里面裹着哪种闪亮的金属丝？"),
            explanation: LText("Copper has free electrons that carry electric current easily with very low resistance.", "铜内部含有大量自由电子，电阻极低，是家用电线最常用的导体。"),
            visualAid: .electricCircuit, visualParam: 1
        ),
        ScienceQuestion(
            id: "g4_u0_q3", grade: 4, unitIndex: 0, domain: .physics,
            prompt: LText("In a parallel circuit with two bulbs, what happens if one bulb unscrews?", "在并联电路里有两个灯泡，如果拧掉其中一个，另一个灯泡会怎样？"),
            options: [LText("The other bulb stays brightly lit", "另一个灯泡依然正常发光"), LText("Both bulbs immediately go dark", "两个灯泡立刻一起熄灭"), LText("The battery turns into ice", "电池会结冰"), LText("The wires vanish", "导线会消失")],
            correctIndex: 0,
            hint: LText("Parallel branches give each bulb its own independent path!", "并联电路中，每个灯泡都有自己独立的电流通道。"),
            explanation: LText("That is why home lights are wired in parallel — turning off your bedroom lamp keeps the kitchen light on!", "并联电路各支路互不影响，所以我们家里每盏灯才能独立开关。"),
            visualAid: .electricCircuit, visualParam: 2
        ),
        ScienceQuestion(
            id: "g4_u1_q1", grade: 4, unitIndex: 1, domain: .physics,
            prompt: LText("What happens when white sunlight passes through a glass triangular prism?", "当一束白色太阳光穿过玻璃三棱镜时，会发生什么现象？"),
            options: [LText("It disperses into a rainbow spectrum", "折射色散成七彩彩虹光谱"), LText("It turns completely black", "完全变成黑色"), LText("It freezes the prism", "让三棱镜结冰"), LText("It turns into sound", "变成声音")],
            correctIndex: 0,
            hint: LText("White light is actually a mix of all rainbow colors!", "白光其实是由红橙黄绿青蓝紫多种色光混合而成的！"),
            explanation: LText("Different wavelengths of light bend by slightly different angles in glass, separating white light into ROYGBIV!", "不同颜色的光在玻璃中折射率略有不同，偏折角度不同，于是白光被分解成七色彩虹。"),
            visualAid: .prismLight, visualParam: 1
        ),
        ScienceQuestion(
            id: "g4_u1_q2", grade: 4, unitIndex: 1, domain: .physics,
            prompt: LText("Why does a straw look 'bent' or broken inside a clear glass of water?", "为什么插在透明水杯里的吸管看起来像是“折断”或弯了一样？"),
            options: [LText("Light refracts (bends) between water and air", "光从水斜射入空气时发生了折射"), LText("Water actually bends plastic", "水真的把吸管掰弯了"), LText("The cup is magnetic", "杯子有磁力"), LText("Gravity pulls the top half", "重力只拉了上半段")],
            correctIndex: 0,
            hint: LText("Light changes speed when crossing from water into air!", "光在水和空气中的传播速度不同，交界处路线发生偏折。"),
            explanation: LText("Refraction bends light rays at the water surface, creating an optical illusion of a shifted straw.", "光由水中斜射入空气时传播方向偏折，大脑沿直线逆推就看到吸管“折断”的错觉。"),
            visualAid: .prismLight, visualParam: 0
        ),
        ScienceQuestion(
            id: "g4_u1_q3", grade: 4, unitIndex: 1, domain: .physics,
            prompt: LText("When red, green, and blue spotlights overlap equally on a white wall, what color appears?", "当红、绿、蓝三束色光等强度重叠照在白墙上时，中间会呈现什么颜色？"),
            options: [LText("White light", "白光"), LText("Black", "黑色"), LText("Brown mud", "泥土棕色"), LText("Invisible", "完全透明")],
            correctIndex: 0,
            hint: LText("Red, Green, and Blue (RGB) are the primary colors of light used in phone screens!", "红、绿、蓝（RGB）是光的三原色，你的 iPhone 屏幕就是靠它们混合发光的！"),
            explanation: LText("Additive RGB light mixing combines red, green, and blue wavelengths to produce bright white light.", "色光遵循加色混合原理，红、绿、蓝三原色等量叠加就会合成白光。"),
            visualAid: .prismLight, visualParam: 2
        ),
        ScienceQuestion(
            id: "g4_u2_q1", grade: 4, unitIndex: 2, domain: .physics,
            prompt: LText("What causes every sound we hear — from guitar strings to drums?", "无论是吉他声还是鼓声，一切声音的根源是什么？"),
            options: [LText("Vibrations", "物体的振动"), LText("Colors changing", "颜色变化"), LText("Cold temperatures", "低温"), LText("Shadows growing", "影子变长")],
            correctIndex: 0,
            hint: LText("Touch your throat softly while humming a song!", "哼歌时轻轻摸摸自己的喉咙，感受到了什么？"),
            explanation: LText("All sound is created by vibrating objects sending pressure waves through air, water, or solids.", "声音由物体振动产生，振动停止，发声也随之停止。"),
            visualAid: .soundWave, visualParam: 1
        ),
        ScienceQuestion(
            id: "g4_u2_q2", grade: 4, unitIndex: 2, domain: .physics,
            prompt: LText("Why can astronauts in outer space NOT hear each other without radios?", "为什么宇航员在太空真空中不靠无线电就听不到彼此说话？"),
            options: [LText("Sound needs a medium like air to travel", "声音传播需要空气等介质，真空不能传声"), LText("Space is too bright", "太空太亮了"), LText("Helmets make voices too loud", "头盔让声音太大"), LText("Stars absorb all English words", "星星吸收了声波")],
            correctIndex: 0,
            hint: LText("No air molecules exist in the vacuum of space to pass vibrations along.", "太空是真空的，没有空气分子来传递振动。"),
            explanation: LText("Sound waves are mechanical vibrations requiring matter (gas, liquid, or solid). Radio waves work in vacuum!", "声波是机械波，必须靠介质传播；无线电波属于电磁波，可以在真空中传播。"),
            visualAid: .soundWave, visualParam: 0
        ),
        ScienceQuestion(
            id: "g4_u2_q3", grade: 4, unitIndex: 2, domain: .physics,
            prompt: LText("Faster vibrations produce a sound with a:", "物体振动得越快（频率越高），发出的声音听起来越："),
            options: [LText("Higher pitch", "音调越高（越清脆尖细）"), LText("Lower pitch", "音调越低沉"), LText("Slower speed", "传得越慢"), LText("Zero loudness", "完全没有响度")],
            correctIndex: 0,
            hint: LText("Compare a tiny bird chirp (fast vibration) to a bass drum (slow vibration).", "想想小鸟清脆的高音和大鼓低沉的声音！"),
            explanation: LText("Higher vibration frequency creates a higher musical pitch; amplitude controls loudness.", "振动频率决定音调高低（越快越高），振幅大小决定声音响度。"),
            visualAid: .soundWave, visualParam: 2
        )
    ]

    static let grade5Questions: [ScienceQuestion] = [
        ScienceQuestion(
            id: "g5_u0_q1", grade: 5, unitIndex: 0, domain: .biology,
            prompt: LText("During photosynthesis, plants use sunlight, water, and carbon dioxide to release which gas?", "植物在光合作用中吸收阳光、水和二氧化碳，释放出人类呼吸必需的哪种气体？"),
            options: [LText("Oxygen (O₂)", "氧气（O₂）"), LText("Helium", "氦气"), LText("Neon", "氖气"), LText("Smoke", "黑烟")],
            correctIndex: 0,
            hint: LText("Forests are called the 'lungs of the Earth' for a reason!", "森林被称为“地球之肺”，因为它们源源不断释放这种气体。"),
            explanation: LText("Chloroplasts inside green leaves convert CO₂ + H₂O + light into glucose and life-giving oxygen (O₂).", "绿叶中的叶绿体利用光能把二氧化碳和水转化为养分，同时释放出氧气。"),
            visualAid: .photosynthesis, visualParam: 1
        ),
        ScienceQuestion(
            id: "g5_u0_q2", grade: 5, unitIndex: 0, domain: .biology,
            prompt: LText("What green pigment inside plant leaves captures solar energy?", "植物叶片里负责捕捉太阳能的绿色色素叫什么？"),
            options: [LText("Chlorophyll", "叶绿素"), LText("Hemoglobin", "血红蛋白"), LText("Calcium", "钙质"), LText("Quartz", "石英")],
            correctIndex: 0,
            hint: LText("It is the exact reason leaves look green in summer!", "正是它让夏天的树叶翠绿欲滴！"),
            explanation: LText("Chlorophyll absorbs red and blue sunlight strongly and reflects green light to drive photosynthesis.", "叶绿素吸收红光和蓝紫光、反射绿光，是光合作用的核心能量捕捉器。"),
            visualAid: .photosynthesis, visualParam: 0
        ),
        ScienceQuestion(
            id: "g5_u0_q3", grade: 5, unitIndex: 0, domain: .biology,
            prompt: LText("In an ecosystem, what vital role do mushrooms and earthworms play?", "在生态系统中，蘑菇、细菌和蚯蚓扮演着什么关键角色？"),
            options: [LText("Decomposers recycling nutrients to soil", "分解者，把落叶残体转化回土壤养分"), LText("Top predators", "顶级捕食者"), LText("Cloud makers", "制造云朵"), LText("Rock melters", "融化岩石")],
            correctIndex: 0,
            hint: LText("Without them, dead fallen leaves would pile up forever!", "如果没有它们，森林里的枯枝落叶就会永远堆积如山！"),
            explanation: LText("Decomposers break down dead organic matter into rich minerals that new plants can reuse.", "分解者将动植物遗体分解为无机盐回归土壤，让生态物质循环生生不息。"),
            visualAid: .foodChain, visualParam: 2
        ),
        ScienceQuestion(
            id: "g5_u1_q1", grade: 5, unitIndex: 1, domain: .chemistry,
            prompt: LText("On the pH scale (0–14), pure neutral water has a pH value of:", "在 0–14 的 pH 酸碱度标尺上，纯净中性水的 pH 值是多少？"),
            options: [LText("7", "7"), LText("1", "1"), LText("14", "14"), LText("0", "0")],
            correctIndex: 0,
            hint: LText("Right in the exact middle between 0 (acid) and 14 (base)!", "正好处于 0（强酸）和 14（强碱）的正中间！"),
            explanation: LText("Below 7 is acidic (like lemon juice), 7 is neutral (pure water), and above 7 is alkaline/basic (like soap).", "pH < 7 为酸性，pH = 7 为中性，pH > 7 为碱性。"),
            visualAid: .phScale, visualParam: 7
        ),
        ScienceQuestion(
            id: "g5_u1_q2", grade: 5, unitIndex: 1, domain: .chemistry,
            prompt: LText("Mixing vinegar (acid) and baking soda (base) produces fizzy bubbles of which gas?", "把食醋（酸）和小苏打（碱）混合后，剧烈冒出的气泡是什么气体？"),
            options: [LText("Carbon dioxide (CO₂)", "二氧化碳（CO₂）"), LText("Liquid gold", "液态黄金"), LText("Pure oxygen", "纯氧气"), LText("Nitrogen ice", "固态氮")],
            correctIndex: 0,
            hint: LText("It is the same gas that makes soda pop fizzy and extinguishes candle flames!", "和汽水气泡、干粉灭火器里常用的气体是同一种！"),
            explanation: LText("This classic chemical reaction creates brand-new substances including carbon dioxide gas (CO₂).", "酸碱化学反应生成了新物质二氧化碳气体，气泡甚至能吹起气球！"),
            visualAid: .phScale, visualParam: 3
        ),
        ScienceQuestion(
            id: "g5_u1_q3", grade: 5, unitIndex: 1, domain: .chemistry,
            prompt: LText("Which is a CHEMICAL change that creates a new substance?", "下面哪一种属于生成了新物质的“化学变化”？"),
            options: [LText("An iron nail rusting in damp air", "铁钉在潮湿空气中生锈"), LText("Folding paper into an airplane", "把纸折成纸飞机"), LText("Melting an ice cube", "把冰块融化成水"), LText("Breaking a wooden stick", "把木棒折成两段")],
            correctIndex: 0,
            hint: LText("Folding or melting only changes shape or state; rust turns iron into iron oxide!", "折纸和融冰只改变形态，生锈则产生了全新的红棕色氧化铁。"),
            explanation: LText("Rusting combines iron with oxygen and moisture to create iron oxide — a permanent chemical change.", "铁生锈是铁与氧气、水反应生成氧化铁的过程，产生了新物质，属于化学变化。"),
            visualAid: .phScale, visualParam: 2
        ),
        ScienceQuestion(
            id: "g5_u2_q1", grade: 5, unitIndex: 2, domain: .earthSpace,
            prompt: LText("What is the thin outermost solid layer of Earth where continents and oceans sit?", "地球最外层承载着大陆和海洋的坚硬薄壳叫什么？"),
            options: [LText("The Crust", "地壳"), LText("The Outer Core", "外地核"), LText("The Inner Core", "内地核"), LText("The Stratosphere", "平流层")],
            correctIndex: 0,
            hint: LText("Just like the thin outer crust of an apple or loaf of bread!", "就像鸡蛋壳或面包表皮一样包在最外面！"),
            explanation: LText("Earth has three main layers: the thin rocky Crust, the hot flowing Mantle, and the dense metal Core.", "地球内部由外向内分为地壳、地幔和地核三层，地壳最薄却孕育了万物。"),
            visualAid: .earthLayers, visualParam: 0
        ),
        ScienceQuestion(
            id: "g5_u2_q2", grade: 5, unitIndex: 2, domain: .earthSpace,
            prompt: LText("Which rock type forms when hot molten magma cools and hardens?", "炽热的岩浆喷出或侵入地下冷却凝固后形成的岩石叫什么？"),
            options: [LText("Igneous rock", "岩浆岩（火成岩）"), LText("Cotton rock", "棉花岩"), LText("Plastic rock", "塑料岩"), LText("Iceberg rock", "冰山岩")],
            correctIndex: 0,
            hint: LText("Its name comes from the Latin word 'ignis', meaning fire!", "它的英文词根来自拉丁语“火”（ignis），中文直接叫岩浆岩！"),
            explanation: LText("Basalt and granite are famous igneous rocks born from cooling volcanic lava or underground magma.", "玄武岩和花岗岩都是典型的岩浆岩，由高温岩浆冷却结晶而成。"),
            visualAid: .earthLayers, visualParam: 1
        ),
        ScienceQuestion(
            id: "g5_u2_q3", grade: 5, unitIndex: 2, domain: .earthSpace,
            prompt: LText("What causes earthquakes and slow drifting of continents?", "是什么力量导致大陆缓慢漂移并引发地震和火山？"),
            options: [LText("Moving tectonic plates", "地壳板块的相互碰撞与运动"), LText("Ocean waves splashing", "海浪拍打沙滩"), LText("Birds migrating south", "候鸟南飞"), LText("Wind blowing clouds", "风吹动云层")],
            correctIndex: 0,
            hint: LText("Earth's outer shell is cracked like giant jigsaw puzzle pieces!", "地球外壳像巨大的拼图板块一样拼接在一起并缓慢移动。"),
            explanation: LText("Convection currents in the mantle slowly move tectonic plates; pressure along plate edges triggers earthquakes.", "地幔热对流驱动岩石圈板块缓慢移动，板块边界挤压错动就会释放巨大能量引发地震。"),
            visualAid: .earthLayers, visualParam: 2
        )
    ]

    static let grade6Questions: [ScienceQuestion] = [
        ScienceQuestion(
            id: "g6_u0_q1", grade: 6, unitIndex: 0, domain: .earthSpace,
            prompt: LText("Why does Earth experience Spring, Summer, Autumn, and Winter?", "地球为什么会产生春夏秋冬四季更替？"),
            options: [LText("Earth's 23.5° axial tilt as it orbits the Sun", "地球地轴倾斜约 23.5° 并绕太阳公转"), LText("The Sun turns off in winter", "太阳在冬天会关灯"), LText("The Moon blocks all warmth", "月亮挡住了热量"), LText("Earth stops spinning in July", "地球七月会停止自转")],
            correctIndex: 0,
            hint: LText("When the Northern Hemisphere tilts toward the Sun, it receives more direct sunlight!", "当北半球朝向太阳倾斜时，太阳直射角度更高、白昼更长！"),
            explanation: LText("Earth's constant 23.5° tilt changes the angle and duration of sunlight in each hemisphere throughout the year.", "地球公转时地轴始终倾斜约 23.5°，导致太阳直射点在南北回归线间移动，形成四季。"),
            visualAid: .solarOrbit, visualParam: 1
        ),
        ScienceQuestion(
            id: "g6_u0_q2", grade: 6, unitIndex: 0, domain: .earthSpace,
            prompt: LText("Which planet in our Solar System is the largest gas giant?", "太阳系八大行星中体积和质量最大的是哪一颗？"),
            options: [LText("Jupiter", "木星"), LText("Mars", "火星"), LText("Mercury", "水星"), LText("Earth", "地球")],
            correctIndex: 0,
            hint: LText("Famous for its swirling Great Red Spot storm!", "它以比地球还大的“大红斑”超级风暴闻名！"),
            explanation: LText("Jupiter is more massive than all the other Solar System planets combined!", "木星的质量比太阳系其他七颗行星加起来的两倍还要大。"),
            visualAid: .solarOrbit, visualParam: 2
        ),
        ScienceQuestion(
            id: "g6_u0_q3", grade: 6, unitIndex: 0, domain: .earthSpace,
            prompt: LText("What causes the Moon to appear to change shape (phases) each month?", "为什么我们每个月看到月亮的形状（月相）会不断阴晴圆缺？"),
            options: [LText("We see different angles of the Moon's sunlit half", "月球绕地球公转，我们看到被太阳照亮的部分角度不同"), LText("The Moon breaks and regrows", "月亮真的会碎掉再长回来"), LText("Clouds paint the Moon black", "云朵把月亮涂黑了"), LText("Earth's shadow causes every phase", "每天都是地球影子挡住了月亮")],
            correctIndex: 0,
            hint: LText("The Sun always lights half of the Moon; our viewing angle changes over ~29.5 days!", "太阳永远照亮月球的一半，只是月球公转到不同位置时我们看到的亮面比例不同。"),
            explanation: LText("As the Moon orbits Earth every 29.5 days, the lit hemisphere turns smoothly from New Moon to Full Moon and back.", "月球自身不发光，随着它约 29.5 天绕地球公转一周，被太阳照亮的半球朝向地球的比例周期性变化。"),
            visualAid: .moonPhases, visualParam: 180
        ),
        ScienceQuestion(
            id: "g6_u1_q1", grade: 6, unitIndex: 1, domain: .earthSpace,
            prompt: LText("During a solar eclipse, which body passes directly between the Sun and Earth?", "发生日食时，哪一颗天体恰好运行到了太阳和地球的中间？"),
            options: [LText("The Moon", "月球"), LText("Mars", "火星"), LText("Saturn", "土星"), LText("Halley's Comet", "哈雷彗星")],
            correctIndex: 0,
            hint: LText("The Moon casts its shadow right onto a narrow strip of Earth!", "月球挡住了阳光，把影子投射在地球表面。"),
            explanation: LText("A solar eclipse happens at New Moon when Sun → Moon → Earth align in a straight line.", "日食发生在农历初一（新月）附近，当太阳、月球、地球连成一线时，月球遮挡了太阳光。"),
            visualAid: .moonPhases, visualParam: 0
        ),
        ScienceQuestion(
            id: "g6_u1_q2", grade: 6, unitIndex: 1, domain: .biology,
            prompt: LText("Which human body system pumps oxygen-rich blood to every cell?", "人体的哪一个系统负责将富含氧气的血液泵送到全身每一个细胞？"),
            options: [LText("Circulatory system", "循环系统（心脏与血管）"), LText("Skeletal system", "骨骼系统"), LText("Digestive system", "消化系统"), LText("Hair follicles", "毛囊系统")],
            correctIndex: 0,
            hint: LText("Your heart beats around 100,000 times a day as its central engine!", "心脏每天跳动约 10 万次，就是这套系统的动力泵！"),
            explanation: LText("The heart, arteries, veins, and capillaries deliver oxygen and nutrients throughout the body.", "循环系统由心脏和纵横交错的血管组成，日夜不息输送氧气和营养。"),
            visualAid: .photosynthesis, visualParam: 2
        ),
        ScienceQuestion(
            id: "g6_u1_q3", grade: 6, unitIndex: 1, domain: .biology,
            prompt: LText("What microscopic molecule inside cells carries inherited genetic instructions?", "细胞核中携带生物遗传信息的微观双螺旋分子叫什么？"),
            options: [LText("DNA", "DNA（脱氧核糖核酸）"), LText("H₂O", "水分子"), LText("Salt crystal", "食盐晶体"), LText("Iron filings", "铁屑")],
            correctIndex: 0,
            hint: LText("Shaped like a twisted ladder called a double helix!", "它的结构像一把优雅旋转的“双螺旋梯子”。"),
            explanation: LText("DNA encodes the blueprint for traits passed from parents to offspring in every living cell.", "DNA 编码着生命的遗传蓝图，决定着眼睛颜色、身高等无数生命特征。"),
            visualAid: .seedSprout, visualParam: 2
        ),
        ScienceQuestion(
            id: "g6_u2_q1", grade: 6, unitIndex: 2, domain: .physics,
            prompt: LText("Which energy source is BOTH renewable and produces zero carbon emissions while generating electricity?", "下面哪种能源既属于可再生能源，发电时又几乎不产生碳排放？"),
            options: [LText("Solar & wind energy", "太阳能与风能"), LText("Burning coal", "燃煤发电"), LText("Diesel oil", "柴油发电"), LText("Dry firewood", "焚烧干柴")],
            correctIndex: 0,
            hint: LText("Sunlight and wind naturally replenish every single day!", "阳光和清风取之不尽、用之不竭。"),
            explanation: LText("Solar panels and wind turbines convert abundant natural energy directly into clean electricity.", "太阳能光伏和风力发电依靠自然界持续补给的能量，清洁环保且可持续。"),
            visualAid: .electricCircuit, visualParam: 2
        ),
        ScienceQuestion(
            id: "g6_u2_q2", grade: 6, unitIndex: 2, domain: .physics,
            prompt: LText("Why do bridge engineers love using triangle trusses in steel bridges?", "为什么桥梁工程师特别喜欢在钢铁大桥中使用“三角形”桁架结构？"),
            options: [LText("Triangles cannot deform without changing side lengths", "三角形具有最强的几何稳定性，不易变形"), LText("Triangles weigh zero", "三角形没有重量"), LText("Triangles attract magnets", "三角形能吸磁铁"), LText("Triangles melt slower", "三角形融化更慢")],
            correctIndex: 0,
            hint: LText("Try pushing the corner of a straw square vs. a straw triangle!", "试着用吸管拼一个正方形和一个三角形，哪个一推就歪？"),
            explanation: LText("A triangle distributes compression and tension forces evenly across all three sides without wobbling.", "三角形的三条边长度固定后形状唯一，受力时能把压力和拉力均匀分散，极度稳固。"),
            visualAid: .leverBalance, visualParam: 2
        ),
        ScienceQuestion(
            id: "g6_u2_q3", grade: 6, unitIndex: 2, domain: .chemistry,
            prompt: LText("Which gas makes up about 78% of Earth's breathable atmosphere?", "地球大气层中体积占比最大（约 78%）的是哪种气体？"),
            options: [LText("Nitrogen (N₂)", "氮气（N₂）"), LText("Oxygen (O₂)", "氧气（O₂）"), LText("Carbon dioxide (CO₂)", "二氧化碳"), LText("Helium (He)", "氦气")],
            correctIndex: 0,
            hint: LText("Surprise! Oxygen is only ~21% — an even bigger share is this inert gas!", "小陷阱！氧气只占约 21%，占比最高的是另一种化学性质很稳定的气体！"),
            explanation: LText("Dry air is roughly 78% Nitrogen, 21% Oxygen, and 1% Argon, CO₂, and other trace gases.", "干燥空气中约 78% 是氮气，21% 是氧气，剩余约 1% 为氩气、二氧化碳等气体。"),
            visualAid: .waterCycle, visualParam: 1
        )
    ]

    static let allQuestions: [ScienceQuestion] =
        grade1Questions + grade2Questions + grade3Questions +
        grade4Questions + grade5Questions + grade6Questions

    static let questionByID: [String: ScienceQuestion] = Dictionary(
        uniqueKeysWithValues: allQuestions.map { ($0.id, $0) }
    )

    // MARK: - Units & Missions Catalog (6 Grades × 3 Units × 3 Missions = 54 Missions)

    private struct UnitBlueprint {
        let grade: Int
        let unitIndex: Int
        let domain: ScienceDomain
        let title: LText
        let subtitle: LText
    }

    private static let unitBlueprints: [UnitBlueprint] = [
        // Grade 1
        UnitBlueprint(grade: 1, unitIndex: 0, domain: .biology, title: LText("Seeds & Life", "萌芽与生命"), subtitle: LText("Living things, roots & sprouting", "辨认生物、植物根系与发芽")),
        UnitBlueprint(grade: 1, unitIndex: 1, domain: .biology, title: LText("Senses & Nature", "感官与自然"), subtitle: LText("Ears, green leaves & hatchlings", "听觉感官、绿叶向阳与卵生动物")),
        UnitBlueprint(grade: 1, unitIndex: 2, domain: .physics, title: LText("Push & Pull", "推力与拉力"), subtitle: LText("Everyday forces & motion", "生活中的推拉之力与运动快慢")),
        // Grade 2
        UnitBlueprint(grade: 2, unitIndex: 0, domain: .chemistry, title: LText("States of Matter", "物质三态"), subtitle: LText("Solid ice, liquid water & gas", "固体、液体、气体的奇妙变身")),
        UnitBlueprint(grade: 2, unitIndex: 1, domain: .physics, title: LText("Magnet Magic", "磁力迷宫"), subtitle: LText("Poles, steel & Earth's compass", "磁极规律、铁磁性与指南针")),
        UnitBlueprint(grade: 2, unitIndex: 2, domain: .biology, title: LText("Food Chains", "草原食物链"), subtitle: LText("Producers, arrows & habitats", "生产者、能量流向与极地适应")),
        // Grade 3
        UnitBlueprint(grade: 3, unitIndex: 0, domain: .earthSpace, title: LText("The Water Cycle", "天空水循环"), subtitle: LText("Evaporation, clouds & rainfall", "蒸发、凝结成云与降水回归")),
        UnitBlueprint(grade: 3, unitIndex: 1, domain: .physics, title: LText("Friction & Gravity", "摩擦与重力"), subtitle: LText("Grip, falling apples & heat", "防滑摩擦、地球引力与搓手生热")),
        UnitBlueprint(grade: 3, unitIndex: 2, domain: .physics, title: LText("Simple Levers", "杠杆与机械"), subtitle: LText("Fulcrums, torque & crowbars", "支点力臂、力矩平衡与开瓶器")),
        // Grade 4
        UnitBlueprint(grade: 4, unitIndex: 0, domain: .physics, title: LText("Electric Circuits", "电流与回路"), subtitle: LText("Closed loops, conductors & parallel", "闭合回路、金属导体与并联电路")),
        UnitBlueprint(grade: 4, unitIndex: 1, domain: .physics, title: LText("Light & Prisms", "三棱镜光学"), subtitle: LText("Refraction, rainbows & RGB light", "彩虹色散、水杯折射与光三原色")),
        UnitBlueprint(grade: 4, unitIndex: 2, domain: .physics, title: LText("Sound Waves", "声波实验室"), subtitle: LText("Vibrations, vacuum & pitch", "物体振动、真空传声与频率音调")),
        // Grade 5
        UnitBlueprint(grade: 5, unitIndex: 0, domain: .biology, title: LText("Green Energy", "光合与生态"), subtitle: LText("Chlorophyll, O₂ & decomposers", "叶绿素、氧气工厂与分解者")),
        UnitBlueprint(grade: 5, unitIndex: 1, domain: .chemistry, title: LText("Acids & Alchemy", "酸碱与变化"), subtitle: LText("pH scale, CO₂ fizz & rusting", "pH 标尺、小苏打冒泡与化学变化")),
        UnitBlueprint(grade: 5, unitIndex: 2, domain: .earthSpace, title: LText("Dynamic Earth", "地球的奥秘"), subtitle: LText("Crust, igneous rock & plates", "地壳圈层、岩浆岩与板块运动")),
        // Grade 6
        UnitBlueprint(grade: 6, unitIndex: 0, domain: .earthSpace, title: LText("Solar System", "太阳系巡航"), subtitle: LText("Seasons, gas giants & Moon phases", "四季成因、木星巨行星与月相")),
        UnitBlueprint(grade: 6, unitIndex: 1, domain: .biology, title: LText("Eclipses & DNA", "日食与生命密码"), subtitle: LText("Solar eclipse, heart & DNA", "日食原理、循环系统与双螺旋")),
        UnitBlueprint(grade: 6, unitIndex: 2, domain: .physics, title: LText("Future Engineer", "未来工程岛"), subtitle: LText("Clean energy, bridges & air", "清洁能源、三角形桁架与大气成分"))
    ]

    static func units(for grade: Int) -> [ScienceUnit] {
        let filtered = unitBlueprints.filter { $0.grade == grade }
        return filtered.map { bp in
            let qs = allQuestions.filter { $0.grade == bp.grade && $0.unitIndex == bp.unitIndex }
            let gradeQs = allQuestions.filter { $0.grade == bp.grade }
            let q1 = qs.count > 0 ? [qs[0].id] : []
            let q2 = qs.count > 1 ? [qs[1].id, qs[0].id] : q1
            let q3 = Array((qs + gradeQs.filter { $0.unitIndex != bp.unitIndex }.prefix(1)).map { $0.id }.prefix(4))

            let m0 = ScienceMission(
                id: "g\(bp.grade)_u\(bp.unitIndex)_m0",
                grade: bp.grade,
                unitIndex: bp.unitIndex,
                missionIndex: 0,
                role: .explore,
                domain: bp.domain,
                title: LText("Concept Spark", "概念启蒙"),
                subtitle: bp.title,
                questionIDs: qs.prefix(2).map { $0.id }
            )
            let m1 = ScienceMission(
                id: "g\(bp.grade)_u\(bp.unitIndex)_m1",
                grade: bp.grade,
                unitIndex: bp.unitIndex,
                missionIndex: 1,
                role: .labCheck,
                domain: bp.domain,
                title: LText("Lab Observation", "实验观察"),
                subtitle: bp.subtitle,
                questionIDs: qs.count >= 3 ? [qs[1].id, qs[2].id, qs[0].id] : q2
            )
            let m2 = ScienceMission(
                id: "g\(bp.grade)_u\(bp.unitIndex)_m2",
                grade: bp.grade,
                unitIndex: bp.unitIndex,
                missionIndex: 2,
                role: .boss,
                domain: bp.domain,
                title: LText("Island Boss Trial", "岛屿终极试炼"),
                subtitle: bp.title,
                questionIDs: q3
            )
            return ScienceUnit(
                id: "g\(bp.grade)_u\(bp.unitIndex)",
                grade: bp.grade,
                unitIndex: bp.unitIndex,
                domain: bp.domain,
                title: bp.title,
                subtitle: bp.subtitle,
                missions: [m0, m1, m2]
            )
        }
    }

    static func dailyWonder(for dateKey: String) -> DailyWonder {
        let hash = dateKey.unicodeScalars.reduce(0) { ($0 * 31 + Int($1.value)) & 0x7FFFFFFF }
        let wonders: [DailyWonder] = [
            DailyWonder(
                id: "wonder_rainbow",
                domain: .physics,
                title: LText("Why Does Rain Paint a Rainbow?", "雨后为什么会出现彩虹？"),
                fact: LText("Millions of suspended raindrops act like tiny glass prisms, refracting and reflecting white sunlight into seven vivid colors!", "悬浮在空中的亿万颗小雨滴就像无数微型三棱镜，把白光折射、反射并色散成七色彩带！"),
                question: grade4Questions[3]
            ),
            DailyWonder(
                id: "wonder_compass",
                domain: .physics,
                title: LText("Earth Is a Giant Magnet!", "地球是一块超级磁铁！"),
                fact: LText("Churning liquid iron deep inside Earth's outer core creates a magnetic shield that deflects solar storms and guides compass needles.", "地球外核中流动的液态铁产生强大地磁场，既保护生命免受太阳风暴侵袭，也指引指南针指向南北。"),
                question: grade2Questions[5]
            ),
            DailyWonder(
                id: "wonder_moon",
                domain: .earthSpace,
                title: LText("Does the Moon Actually Shrink?", "月亮真的会变小吗？"),
                fact: LText("The Moon never changes size — we simply view its sunlit half from changing orbital angles every 29.5 days.", "月亮大小从未改变，只是它绕地球公转时，我们看到被太阳照亮的那半边球面的角度不断变化。"),
                question: grade6Questions[2]
            ),
            DailyWonder(
                id: "wonder_air",
                domain: .chemistry,
                title: LText("What Are You Breathing Right Now?", "你此刻吸进的空气里最多的是什么？"),
                fact: LText("Every breath you take is nearly four-fifths Nitrogen (78%) and about one-fifth Oxygen (21%)!", "你吸进的每一口空气中，几乎五分之四都是氮气（78%），氧气约占五分之一（21%）！"),
                question: grade6Questions[8]
            ),
            DailyWonder(
                id: "wonder_truss",
                domain: .physics,
                title: LText("The Secret Shape Behind Every Bridge", "藏在每座大桥里的最强几何图形"),
                fact: LText("Triangles lock all three angles when their side lengths are fixed — making triangular steel trusses virtually unbendable!", "三角形三边确定后角度唯一锁死，因此桥梁与塔吊都靠三角形桁架来承受千吨重压。"),
                question: grade6Questions[7]
            )
        ]
        return wonders[hash % wonders.count]
    }
}
