let
    Source = Table.Distinct(Table.SelectColumns(Reservations, {"Booking Channel"})),
    Type = Table.AddColumn(Source, "Channel Type", each if Text.StartsWith([Booking Channel], "Online") then "En ligne" else "Hors ligne", type text)
in
    Type
