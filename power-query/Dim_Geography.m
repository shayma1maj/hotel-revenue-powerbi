let
    Regions = #table({"Nationality", "Region"}, {
        {"Canada", "Amérique du Nord"}, {"USA", "Amérique du Nord"},
        {"Mexico", "Amérique latine"}, {"Argentina", "Amérique latine"}, {"Brazil", "Amérique latine"}, {"Chile", "Amérique latine"}, {"Colombia", "Amérique latine"},
        {"Denmark", "Europe"}, {"France", "Europe"}, {"Germany", "Europe"}, {"Greece", "Europe"}, {"Italy", "Europe"}, {"Netherlands", "Europe"}, {"Norway", "Europe"}, {"Portugal", "Europe"}, {"Russia", "Europe"}, {"Spain", "Europe"}, {"Sweden", "Europe"}, {"Switzerland", "Europe"}, {"UK", "Europe"}, {"Ukraine", "Europe"},
        {"China", "Asie"}, {"India", "Asie"}, {"Indonesia", "Asie"}, {"Japan", "Asie"}, {"Malaysia", "Asie"}, {"Philippines", "Asie"}, {"South Korea", "Asie"}, {"Thailand", "Asie"}, {"Vietnam", "Asie"},
        {"Saudi Arabia", "Moyen-Orient"}, {"UAE", "Moyen-Orient"}, {"Turkey", "Moyen-Orient"},
        {"Egypt", "Afrique"}, {"Ghana", "Afrique"}, {"Kenya", "Afrique"}, {"Nigeria", "Afrique"}, {"South Africa", "Afrique"},
        {"Australia", "Océanie"}, {"New Zealand", "Océanie"}
    }),
    Pays = Table.Distinct(Table.SelectColumns(Reservations, {"Nationality"})),
    Fusion = Table.NestedJoin(Pays, {"Nationality"}, Regions, {"Nationality"}, "R", JoinKind.LeftOuter),
    Resultat = Table.ExpandTableColumn(Fusion, "R", {"Region"}),
    Types = Table.TransformColumnTypes(Resultat, {{"Nationality", type text}, {"Region", type text}})
in
    Types
