# locational_banking_stats.csv — reference

Schema reference for `data/BIS/locational_banking_stats.csv`. The CSV itself is not committed to Git (see `.gitignore`); it must be obtained separately from BIS.

- Columns: 28
- Data rows: 37,410,915
- Approximate file size: 16.65 GiB

## Column names

| # | Column |
| --- | --- |
| 1 | `STRUCTURE` |
| 2 | `STRUCTURE_ID` |
| 3 | `ACTION` |
| 4 | `FREQ:Frequency` |
| 5 | `L_MEASURE:Measure` |
| 6 | `L_POSITION:Balance sheet position` |
| 7 | `L_INSTR:Type of instruments` |
| 8 | `L_DENOM:Currency denomination` |
| 9 | `L_CURR_TYPE:Currency type of reporting country` |
| 10 | `L_PARENT_CTY:Parent country` |
| 11 | `L_REP_BANK_TYPE:Type of reporting institutions` |
| 12 | `L_REP_CTY:Reporting country` |
| 13 | `L_CP_SECTOR:Counterparty sector` |
| 14 | `L_CP_COUNTRY:Counterparty country` |
| 15 | `L_POS_TYPE:Position type` |
| 16 | `TIME_PERIOD:Time period or range` |
| 17 | `OBS_VALUE:Observation Value` |
| 18 | `DECIMALS:Decimals` |
| 19 | `UNIT_MEASURE:Unit of measure` |
| 20 | `UNIT_MULT:Unit Multiplier` |
| 21 | `TIME_FORMAT:Time Format` |
| 22 | `COLLECTION:Collection Indicator` |
| 23 | `ORG_VISIBILITY:Organisation visibility` |
| 24 | `AVAILABILITY:Availability` |
| 25 | `TITLE_GRP:Title` |
| 26 | `OBS_STATUS:Observation Status` |
| 27 | `OBS_CONF:Observation confidentiality` |
| 28 | `OBS_PRE_BREAK:Pre-Break Observation` |

## First five rows (all columns)

These sample rows show the value format associated with each column. `TIME_PERIOD` is blank in early structural rows and populated in observation rows.

| STRUCTURE | STRUCTURE_ID | ACTION | FREQ:Frequency | L_MEASURE:Measure | L_POSITION:Balance sheet position | L_INSTR:Type of instruments | L_DENOM:Currency denomination | L_CURR_TYPE:Currency type of reporting country | L_PARENT_CTY:Parent country | L_REP_BANK_TYPE:Type of reporting institutions | L_REP_CTY:Reporting country | L_CP_SECTOR:Counterparty sector | L_CP_COUNTRY:Counterparty country | L_POS_TYPE:Position type | TIME_PERIOD:Time period or range | OBS_VALUE:Observation Value | DECIMALS:Decimals | UNIT_MEASURE:Unit of measure | UNIT_MULT:Unit Multiplier | TIME_FORMAT:Time Format | COLLECTION:Collection Indicator | ORG_VISIBILITY:Organisation visibility | AVAILABILITY:Availability | TITLE_GRP:Title | OBS_STATUS:Observation Status | OBS_CONF:Observation confidentiality | OBS_PRE_BREAK:Pre-Break Observation |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| dataflow | BIS:WS_LBS_D_PUB(1.0): Locational banking | I |  | S: Amounts outstanding / Stocks | L: Total liabilities | A: All instruments | EUR: Euro | A: All currencies (=D+F+U) | 5J: All countries | A: All reporting banks/institutions (domestic, foreign, consortium and unclassified) | 5A: All reporting countries | B: Banks, total | MH: Marshall Islands | N: Cross-border |  |  | 3: Three | USD: US dollar | 6: Millions |  |  |  | K: Free, last value not to be published prior to embargo date |  |  |  |  |
| dataflow | BIS:WS_LBS_D_PUB(1.0): Locational banking | I |  | F: FX and break adjusted change (BIS calculated) | C: Total claims | A: All instruments | TO1: All currencies | A: All currencies (=D+F+U) | 5J: All countries | A: All reporting banks/institutions (domestic, foreign, consortium and unclassified) | IT: Italy | P: Non-financial sectors | 5J: All countries | A: All |  |  | 3: Three | USD: US dollar | 6: Millions |  |  |  | K: Free, last value not to be published prior to embargo date |  |  |  |  |
| dataflow | BIS:WS_LBS_D_PUB(1.0): Locational banking | I |  | G: Annual growth (BIS calculated) | C: Total claims | A: All instruments | USD: US dollar | A: All currencies (=D+F+U) | 5J: All countries | A: All reporting banks/institutions (domestic, foreign, consortium and unclassified) | 5A: All reporting countries | U: Unallocated by sector | SR: Suriname | N: Cross-border |  |  | 3: Three | USD: US dollar | 6: Millions |  |  |  | K: Free, last value not to be published prior to embargo date |  |  |  |  |
| dataflow | BIS:WS_LBS_D_PUB(1.0): Locational banking | I |  | F: FX and break adjusted change (BIS calculated) | L: Total liabilities | I: Derivatives and Other instruments | TO1: All currencies | A: All currencies (=D+F+U) | 5J: All countries | A: All reporting banks/institutions (domestic, foreign, consortium and unclassified) | 5A: All reporting countries | H: Households and NPISHs | JP: Japan | N: Cross-border |  |  | 3: Three | USD: US dollar | 6: Millions |  |  |  | K: Free, last value not to be published prior to embargo date |  |  |  |  |
| dataflow | BIS:WS_LBS_D_PUB(1.0): Locational banking | I |  | F: FX and break adjusted change (BIS calculated) | L: Total liabilities | G: Loans and deposits | TO1: All currencies | A: All currencies (=D+F+U) | 5J: All countries | A: All reporting banks/institutions (domestic, foreign, consortium and unclassified) | JE: Jersey | N: Non-banks, total | BO: Bolivia | N: Cross-border |  |  | 3: Three | USD: US dollar | 6: Millions |  |  |  | K: Free, last value not to be published prior to embargo date |  |  |  |  |
