let
    Source = Table.Distinct(Table.SelectColumns(Reservations, {"Room Type"}))
in
    Source
