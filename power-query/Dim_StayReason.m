let
    Source = Table.Distinct(Table.SelectColumns(Reservations, {"Stay Reason"}))
in
    Source
