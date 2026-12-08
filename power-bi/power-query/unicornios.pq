let
    Fonte = Csv.Document(
        File.Contents(CsvPath),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    Cabecalhos = Table.PromoteHeaders(Fonte, [PromoteAllScalars=true]),
    RemoverIndice = Table.RemoveColumns(Cabecalhos, {"Unnamed: 0"}, MissingField.Ignore),
    ValuationNumerico = Table.TransformColumns(
        RemoverIndice,
        {{"Valuation ($B)", each Number.FromText(Text.Remove(_, {"$"}), "en-US"), type number}}
    ),
    DataConvertida = Table.TransformColumnTypes(
        ValuationNumerico,
        {{"Date Joined", type date}}
    ),
    CidadeTratada = Table.ReplaceValue(
        DataConvertida,
        null,
        "Não informado",
        Replacer.ReplaceValue,
        {"City"}
    ),
    AnoEntrada = Table.AddColumn(
        CidadeTratada,
        "Join_Year",
        each Date.Year([Date Joined]),
        Int64.Type
    ),
    CompanyKey = Table.AddColumn(
        AnoEntrada,
        "CompanyKey",
        each [Company] & "|" & [Country] & "|" & [Industry],
        type text
    )
in
    CompanyKey
