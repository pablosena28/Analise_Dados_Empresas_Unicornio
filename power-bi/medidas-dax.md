# Medidas DAX

```DAX
Unicórnios =
DISTINCTCOUNT ( FatoUnicornios[CompanyKey] )

Valuation Total US$ bi =
SUM ( FatoUnicornios[Valuation ($B)] )

Valuation Médio US$ bi =
AVERAGE ( FatoUnicornios[Valuation ($B)] )

Países =
DISTINCTCOUNT ( FatoUnicornios[Country] )

Setores =
DISTINCTCOUNT ( FatoUnicornios[Industry] )

Novos Unicórnios =
[Unicórnios]

Novos Unicórnios Ano Anterior =
CALCULATE ( [Novos Unicórnios], DATEADD ( DimData[Date], -1, YEAR ) )

Crescimento YoY % =
DIVIDE (
    [Novos Unicórnios] - [Novos Unicórnios Ano Anterior],
    [Novos Unicórnios Ano Anterior]
)

Participação Valuation % =
DIVIDE (
    [Valuation Total US$ bi],
    CALCULATE ( [Valuation Total US$ bi], ALL ( DimSetor ) )
)

Investidores Distintos =
DISTINCTCOUNT ( DimInvestidor[Investor] )

Empresas por Investidor =
DISTINCTCOUNT ( PonteEmpresaInvestidor[CompanyKey] )
```
