# Modelo dimensional

## FatoUnicornios

Granularidade: uma empresa por registro da fonte.

Campos:
- Company
- Valuation ($B)
- Date Joined
- Country
- City
- Industry
- Join_Year

## Dimensões

- `DimData`
- `DimPais`
- `DimSetor`
- `DimEmpresa`

## Investidores

Como `Select Investors` contém vários nomes por empresa, usar:

```text
DimInvestidor 1:* PonteEmpresaInvestidor *:1 DimEmpresa
                                      |
                                      1
                                      |
                                FatoUnicornios
```

A ponte deve conter:
- Company
- Investor

## Relacionamentos

- DimData[Date] 1:* FatoUnicornios[Date Joined]
- DimPais[Country] 1:* FatoUnicornios[Country]
- DimSetor[Industry] 1:* FatoUnicornios[Industry]
- DimEmpresa[CompanyKey] 1:* FatoUnicornios[CompanyKey]
- DimInvestidor[Investor] 1:* PonteEmpresaInvestidor[Investor]

## Cuidados

O nome `Bolt` aparece em empresas distintas. Crie uma chave surrogate combinando empresa, país e setor em vez de usar apenas `Company`.
