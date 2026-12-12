let
    S23 = hotel_reservations_2023_large,
    Id23 = Table.ReplaceValue(S23, "GUEST-", "GUEST-2023-", Replacer.ReplaceText, {"Guest ID"}),
    Res23 = Table.ReplaceValue(Id23, "RES-", "RES-2023-", Replacer.ReplaceText, {"Reservation ID"}),
    Fusion = Table.Combine({Res23, hotel_reservations_2024}),
    SansTel = Table.RemoveColumns(Fusion, {"Contact Phone"}),
    Annulation = Table.TransformColumns(SansTel, {{"Cancellation Status", Text.Proper, type text}}),
    Extras = Table.ReplaceValue(Annulation, null, 0, Replacer.ReplaceValue, {"Extra Services Costs ($)"}),
    Split = Table.SplitColumn(Extras, "Number of Guests", Splitter.SplitTextByDelimiter(", "), {"Adults", "Children"}),
    Nombres = Table.TransformColumns(Split, {{"Adults", each if _ = null then null else Number.From(Text.BeforeDelimiter(_, " ")), Int64.Type}, {"Children", each if _ = null then null else Number.From(Text.BeforeDelimiter(_, " ")), Int64.Type}}),
    Types = Table.TransformColumnTypes(Nombres, {{"Total Amount ($)", type number}, {"Extra Services Costs ($)", type number}, {"Check-In Date", type date}, {"Check-Out Date", type date}, {"Booking Date", type date}}),
    Incoherence = Table.AddColumn(Types, "Is Incoherent", each [Cancellation Status] = "No" and [#"Check-In Date"] = null, type logical)
in
    Incoherence
