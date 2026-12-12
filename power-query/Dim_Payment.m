let
    Source = Table.Distinct(Table.SelectColumns(Reservations, {"Payment Method"}))
in
    Source
