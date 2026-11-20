import Foundation

/// The bakery's menu, as the mock backend serves it.
enum MockMenu {
    static let pastries: [Pastry] = [
        // Пирожки
        Pastry(id: "echpochmak", nameRU: "Эчпочмак", nameEN: "Echpochmak", summaryRU: "Треугольный пирожок с говядиной, луком и картофелем. Подаётся горячим с бульоном.", summaryEN: "Triangular pie with beef, onion and potato. Served hot with broth.", price: 140, weight: 150, category: .smallPies),
        Pastry(id: "peremyach", nameRU: "Перемяч", nameEN: "Peremyach", summaryRU: "Жареный пирожок с открытым центром и сочной мясной начинкой.", summaryEN: "Fried pie with an open centre and a juicy meat filling.", price: 120, weight: 120, category: .smallPies),
        Pastry(id: "kystyby", nameRU: "Кыстыбый", nameEN: "Kystybyi", summaryRU: "Тонкая лепёшка, сложенная пополам, с картофельным пюре и топлёным маслом.", summaryEN: "Thin flatbread folded in half, filled with mashed potato and ghee.", price: 110, weight: 130, category: .smallPies),
        Pastry(id: "sochnik", nameRU: "Сочник", nameEN: "Sochnik", summaryRU: "Песочная лепёшка, сложенная пополам, с нежной творожной начинкой.", summaryEN: "Shortcrust turnover folded in half, with a delicate cottage cheese filling.", price: 90, weight: 100, category: .smallPies),
        Pastry(id: "rasstegai", nameRU: "Расстегай", nameEN: "Rasstegai", summaryRU: "Пирожок-лодочка с рыбой и открытым верхом.", summaryEN: "Boat-shaped pie with fish and an open top.", price: 180, weight: 160, category: .smallPies),
        Pastry(id: "pirozhki", nameRU: "Пирожки", nameEN: "Pirozhki", summaryRU: "Печёные пирожки с капустой, три штуки.", summaryEN: "Baked pies with cabbage, three pieces.", price: 150, weight: 180, category: .smallPies),

        // Пироги
        Pastry(id: "belesh", nameRU: "Бәлеш", nameEN: "Balish", summaryRU: "Большой закрытый пирог с мясом и картофелем, томлённый в печи несколько часов.", summaryEN: "Large closed pie with meat and potato, slow-baked in the oven for hours.", price: 1290, weight: 1200, category: .bigPies),
        Pastry(id: "gubadia", nameRU: "Губадия", nameEN: "Gubadia", summaryRU: "Праздничный многослойный пирог с рисом, изюмом, курагой и кортом.", summaryEN: "Festive layered pie with rice, raisins, dried apricots and qort.", price: 890, weight: 900, category: .bigPies),
        Pastry(id: "kulebyaka", nameRU: "Кулебяка", nameEN: "Kulebyaka", summaryRU: "Пирог с несколькими слоями начинки: капуста, грибы, яйцо.", summaryEN: "Pie with several layers of filling: cabbage, mushrooms, egg.", price: 990, weight: 1000, category: .bigPies),
        Pastry(id: "kurnik", nameRU: "Курник", nameEN: "Kurnik", summaryRU: "Высокий пирог с курицей и грибами под блинами.", summaryEN: "Tall pie with chicken and mushrooms under pancake layers.", price: 1190, weight: 1100, category: .bigPies),

        // Сладости
        Pastry(id: "chak-chak", nameRU: "Чак-чак", nameEN: "Chak-chak", summaryRU: "Хрустящие палочки из теста в густом медовом сиропе. Главная сладость татарского стола.", summaryEN: "Crispy dough sticks in thick honey syrup. The signature sweet of the Tatar table.", price: 690, weight: 500, category: .sweets),
        Pastry(id: "talkysh-kalyeve", nameRU: "Талкыш калеве", nameEN: "Talkysh kaleve", summaryRU: "Воздушная сладость из мёда и сахара, тающая во рту.", summaryEN: "Airy honey and sugar sweet that melts in the mouth.", price: 450, weight: 200, category: .sweets),
        Pastry(id: "baursak", nameRU: "Баурсак", nameEN: "Baursak", summaryRU: "Пышные шарики из дрожжевого теста, обжаренные в масле.", summaryEN: "Fluffy yeast dough balls, fried in oil.", price: 260, weight: 300, category: .sweets),
        Pastry(id: "kosh-tele", nameRU: "Кош теле", nameEN: "Kosh tele", summaryRU: "«Птичий язык»: тонкий хворост, посыпанный сахарной пудрой.", summaryEN: "\"Bird's tongue\": thin crisp fritters dusted with powdered sugar.", price: 320, weight: 250, category: .sweets),
        Pastry(id: "vatrushka", nameRU: "Ватрушка", nameEN: "Vatrushka", summaryRU: "Сдобная булочка с творогом и ванилью.", summaryEN: "Sweet bun with cottage cheese and vanilla.", price: 95, weight: 110, category: .sweets),
        Pastry(id: "tula-pryanik", nameRU: "Тульский пряник", nameEN: "Tula gingerbread", summaryRU: "Печатный пряник с повидлом и медовой глазурью.", summaryEN: "Stamped gingerbread with fruit jam and honey glaze.", price: 380, weight: 300, category: .sweets),

        // Торты
        Pastry(id: "medovik", nameRU: "Медовик", nameEN: "Medovik", summaryRU: "Медовые коржи со сметанным кремом. Целый торт.", summaryEN: "Honey cake layers with sour cream frosting. A whole cake.", price: 1890, weight: 1500, category: .cakes),
        Pastry(id: "napoleon", nameRU: "Наполеон", nameEN: "Napoleon", summaryRU: "Слоёные коржи с заварным кремом и хрустящей крошкой.", summaryEN: "Puff pastry layers with custard and crisp crumbs.", price: 1790, weight: 1400, category: .cakes),
        Pastry(id: "ptichye-moloko", nameRU: "Птичье молоко", nameEN: "Bird's milk cake", summaryRU: "Нежное суфле на бисквите под шоколадной глазурью.", summaryEN: "Delicate soufflé on sponge under chocolate glaze.", price: 1990, weight: 1200, category: .cakes),

        // Блины и сырники
        Pastry(id: "bliny", nameRU: "Блины", nameEN: "Blini", summaryRU: "Тонкие блины на молоке, пять штук со сметаной или вареньем.", summaryEN: "Thin milk crepes, five pieces with sour cream or jam.", price: 240, weight: 250, category: .pancakes),
        Pastry(id: "syrniki", nameRU: "Сырники", nameEN: "Syrniki", summaryRU: "Румяные творожные сырники, четыре штуки со сметаной.", summaryEN: "Golden cottage cheese pancakes, four pieces with sour cream.", price: 290, weight: 200, category: .pancakes),
    ]

    /// Reviews the bakery starts with.
    static let reviews: [Review] = [
        Review(pastryID: "chak-chak", author: "Алсу", rating: 5, text: "Как у бабушки в Казани. Мёда ровно столько, сколько нужно.", date: .now.addingTimeInterval(-86_400 * 3)),
        Review(pastryID: "chak-chak", author: "Иван", rating: 4, text: "Очень вкусно, но коробку съели за вечер.", date: .now.addingTimeInterval(-86_400 * 8)),
        Review(pastryID: "echpochmak", author: "Рустем", rating: 5, text: "Сочный, с бульоном — то что надо.", date: .now.addingTimeInterval(-86_400)),
        Review(pastryID: "medovik", author: "Марина", rating: 5, text: "Лучший медовик в городе.", date: .now.addingTimeInterval(-86_400 * 5)),
    ]
}
