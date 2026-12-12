let
    Debut = #date(2022, 11, 1),
    Fin = #date(2025, 1, 31),
    Liste = List.Dates(Debut, Duration.Days(Fin - Debut) + 1, #duration(1, 0, 0, 0)),
    T = Table.FromList(Liste, Splitter.SplitByNothing(), {"Date"}),
    Typee = Table.TransformColumnTypes(T, {{"Date", type date}}),
    Annee = Table.AddColumn(Typee, "Annee", each Date.Year([Date]), Int64.Type),
    Trimestre = Table.AddColumn(Annee, "Trimestre", each "T" & Text.From(Date.QuarterOfYear([Date])), type text),
    MoisNum = Table.AddColumn(Trimestre, "Mois Num", each Date.Month([Date]), Int64.Type),
    Mois = Table.AddColumn(MoisNum, "Mois", each Text.Proper(Date.MonthName([Date], "fr-FR")), type text),
    AnneeMois = Table.AddColumn(Mois, "Annee Mois", each Date.ToText([Date], "yyyy-MM"), type text),
    Jour = Table.AddColumn(AnneeMois, "Jour Semaine", each Text.Proper(Date.DayOfWeekName([Date], "fr-FR")), type text)
in
    Jour
