# Power BI — Unicorn Market Intelligence

Camada de Business Intelligence do projeto de empresas unicórnio.

A fonte é `data/raw/startups_2021_end.csv`, com 936 empresas, 47 países e 17 setores.

## Páginas

1. **Executive Overview** — empresas, valuation total, países, setores e evolução temporal.
2. **Geografia** — mapa, países e cidades.
3. **Setores** — volume, valuation e ticket médio por indústria.
4. **Investidores** — recorrência de investidores e exposição por setor/país.
5. **Brasil** — recorte das 15 empresas brasileiras da base.

## Diferencial de BI

A coluna `Select Investors` é multivalorada. A consulta Power Query fornecida cria uma tabela ponte de investidores, permitindo filtros e análises corretas sem duplicar a fato principal.
