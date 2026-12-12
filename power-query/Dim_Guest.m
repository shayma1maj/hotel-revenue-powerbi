let
    Source = Table.Distinct(Table.SelectColumns(Reservations, {"Guest ID", "Guest Name", "Loyalty Member", "Visit Frequency"}), {"Guest ID"}),
    Fidelite = Table.TransformColumns(Source, {{"Loyalty Member", each if _ = null or Text.Trim(_) = "" then "None" else _, type text}})
in
    Fidelite
