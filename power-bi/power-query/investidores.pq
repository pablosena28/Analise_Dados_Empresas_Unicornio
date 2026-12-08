let
    Base = Unicornios,
    Colunas = Table.SelectColumns(Base, {"CompanyKey", "Select Investors"}),
    SemNulos = Table.SelectRows(Colunas, each [Select Investors] <> null and Text.Trim([Select Investors]) <> ""),
    ComoLista = Table.TransformColumns(
        SemNulos,
        {{"Select Investors", Splitter.SplitTextByDelimiter(",", QuoteStyle.Csv)}}
    ),
    Expandido = Table.ExpandListColumn(ComoLista, "Select Investors"),
    Renomeado = Table.RenameColumns(Expandido, {{"Select Investors", "Investor"}}),
    Limpo = Table.TransformColumns(Renomeado, {{"Investor", Text.Trim, type text}}),
    Distinto = Table.Distinct(Limpo)
in
    Distinto
