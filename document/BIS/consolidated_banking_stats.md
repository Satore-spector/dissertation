# consolidated_banking_stats.csv — reference

Schema reference for `data/BIS/consolidated_banking_stats.csv`. The CSV itself is not committed to Git (see `.gitignore`); it must be obtained separately from BIS.

- Columns: 27
- Data rows: 11,549,619
- Approximate file size: 4.43 GiB

## Column names

| # | Column |
| --- | --- |
| 1 | `STRUCTURE` |
| 2 | `STRUCTURE_ID` |
| 3 | `ACTION` |
| 4 | `FREQ:Frequency` |
| 5 | `L_MEASURE:Measure` |
| 6 | `L_REP_CTY:Reporting country` |
| 7 | `CBS_BANK_TYPE:CBS bank type` |
| 8 | `CBS_BASIS:CBS reporting basis` |
| 9 | `L_POSITION:Balance sheet position` |
| 10 | `L_INSTR:Type of instruments` |
| 11 | `REM_MATURITY:Remaining maturity` |
| 12 | `CURR_TYPE_BOOK:Currency type of booking location` |
| 13 | `L_CP_SECTOR:Counterparty sector` |
| 14 | `L_CP_COUNTRY:Counterparty country` |
| 15 | `TIME_PERIOD:Time period or range` |
| 16 | `OBS_VALUE:Observation Value` |
| 17 | `DECIMALS:Decimals` |
| 18 | `UNIT_MEASURE:Unit of measure` |
| 19 | `UNIT_MULT:Unit Multiplier` |
| 20 | `TIME_FORMAT:Time Format` |
| 21 | `COLLECTION:Collection Indicator` |
| 22 | `ORG_VISIBILITY:Organisation visibility` |
| 23 | `AVAILABILITY:Availability` |
| 24 | `TITLE_GRP:Title` |
| 25 | `OBS_STATUS:Observation Status` |
| 26 | `OBS_CONF:Observation confidentiality` |
| 27 | `OBS_PRE_BREAK:Pre-Break Observation` |

## First five rows (all columns)

These sample rows show the value format associated with each column. `TIME_PERIOD` is blank in early structural rows and populated in observation rows.

| STRUCTURE | STRUCTURE_ID | ACTION | FREQ:Frequency | L_MEASURE:Measure | L_REP_CTY:Reporting country | CBS_BANK_TYPE:CBS bank type | CBS_BASIS:CBS reporting basis | L_POSITION:Balance sheet position | L_INSTR:Type of instruments | REM_MATURITY:Remaining maturity | CURR_TYPE_BOOK:Currency type of booking location | L_CP_SECTOR:Counterparty sector | L_CP_COUNTRY:Counterparty country | TIME_PERIOD:Time period or range | OBS_VALUE:Observation Value | DECIMALS:Decimals | UNIT_MEASURE:Unit of measure | UNIT_MULT:Unit Multiplier | TIME_FORMAT:Time Format | COLLECTION:Collection Indicator | ORG_VISIBILITY:Organisation visibility | AVAILABILITY:Availability | TITLE_GRP:Title | OBS_STATUS:Observation Status | OBS_CONF:Observation confidentiality | OBS_PRE_BREAK:Pre-Break Observation |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| dataflow | BIS:WS_CBS_PUB(1.0): Consolidated banking | I |  | S: Amounts outstanding / Stocks | CH: Switzerland | 4R: Domestic banks(4B), excl. domestic positions | Q: Net risk transfers (Inward-Outward) | C: Total claims | A: All instruments | A: Total (all maturities) | TO1: All currencies | A: All sectors | WS: Samoa |  |  | 3: Three | USD: US dollar | 6: Millions |  |  |  | K: Free, last value not to be published prior to embargo date |  |  |  |  |
| dataflow | BIS:WS_CBS_PUB(1.0): Consolidated banking | I |  | B: Break in stocks | TW: Chinese Taipei | 4O: All excluding 4C banks, excl. domestic positions (= 4R + 4Q +4V) | Q: Net risk transfers (Inward-Outward) | C: Total claims | A: All instruments | A: Total (all maturities) | TO1: All currencies | A: All sectors | HK: Hong Kong SAR |  |  | 3: Three | USD: US dollar | 6: Millions |  |  |  | K: Free, last value not to be published prior to embargo date |  |  |  |  |
| dataflow | BIS:WS_CBS_PUB(1.0): Consolidated banking | I |  | S: Amounts outstanding / Stocks | CH: Switzerland | 4R: Domestic banks(4B), excl. domestic positions | Q: Net risk transfers (Inward-Outward) | C: Total claims | A: All instruments | A: Total (all maturities) | TO1: All currencies | A: All sectors | WF: Wallis and Futuna Islands |  |  | 3: Three | USD: US dollar | 6: Millions |  |  |  | K: Free, last value not to be published prior to embargo date |  |  |  |  |
| dataflow | BIS:WS_CBS_PUB(1.0): Consolidated banking | I |  | B: Break in stocks | TW: Chinese Taipei | 4O: All excluding 4C banks, excl. domestic positions (= 4R + 4Q +4V) | Q: Net risk transfers (Inward-Outward) | C: Total claims | A: All instruments | A: Total (all maturities) | TO1: All currencies | A: All sectors | ID: Indonesia |  |  | 3: Three | USD: US dollar | 6: Millions |  |  |  | K: Free, last value not to be published prior to embargo date |  |  |  |  |
| dataflow | BIS:WS_CBS_PUB(1.0): Consolidated banking | I |  | B: Break in stocks | TW: Chinese Taipei | 4O: All excluding 4C banks, excl. domestic positions (= 4R + 4Q +4V) | Q: Net risk transfers (Inward-Outward) | C: Total claims | A: All instruments | A: Total (all maturities) | TO1: All currencies | A: All sectors | IE: Ireland |  |  | 3: Three | USD: US dollar | 6: Millions |  |  |  | K: Free, last value not to be published prior to embargo date |  |  |  |  |
