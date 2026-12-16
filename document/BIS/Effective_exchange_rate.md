# Effective_exchange_rate.csv — reference

Schema reference for `data/BIS/Effective_exchange_rate.csv`. The CSV itself is not committed to Git (see `.gitignore`); it must be obtained separately from BIS.

- Columns: 16
- Data rows: 1,209,577
- Approximate file size: 0.28 GiB

## Column names

| # | Column |
| --- | --- |
| 1 | `STRUCTURE` |
| 2 | `STRUCTURE_ID` |
| 3 | `ACTION` |
| 4 | `FREQ:Frequency` |
| 5 | `EER_TYPE:Type` |
| 6 | `EER_BASKET:Basket` |
| 7 | `REF_AREA:Reference area` |
| 8 | `TIME_PERIOD:Time period or range` |
| 9 | `OBS_VALUE:Observation Value` |
| 10 | `TIME_FORMAT:Time Format` |
| 11 | `COLLECTION:Collection Indicator` |
| 12 | `TITLE_TS:Title (tseries level)` |
| 13 | `UNIT_MEASURE:Unit of measure` |
| 14 | `OBS_STATUS:Observation Status` |
| 15 | `OBS_CONF:Observation confidentiality` |
| 16 | `OBS_PRE_BREAK:Pre-Break Observation` |

## First five rows (all columns)

These sample rows show the value format associated with each column. `TIME_PERIOD` is blank in early structural rows and populated in observation rows.

| STRUCTURE | STRUCTURE_ID | ACTION | FREQ:Frequency | EER_TYPE:Type | EER_BASKET:Basket | REF_AREA:Reference area | TIME_PERIOD:Time period or range | OBS_VALUE:Observation Value | TIME_FORMAT:Time Format | COLLECTION:Collection Indicator | TITLE_TS:Title (tseries level) | UNIT_MEASURE:Unit of measure | OBS_STATUS:Observation Status | OBS_CONF:Observation confidentiality | OBS_PRE_BREAK:Pre-Break Observation |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| dataflow | BIS:WS_EER(1.0): Effective exchange rates | I |  | N: Nominal | N: Narrow (27 economies) | DK: Denmark |  |  |  |  |  | 882: Index, 2020 = 100 |  |  |  |
| dataflow | BIS:WS_EER(1.0): Effective exchange rates | I |  | N: Nominal | B: Broad (64 economies) | PE: Peru |  |  |  |  |  | 882: Index, 2020 = 100 |  |  |  |
| dataflow | BIS:WS_EER(1.0): Effective exchange rates | I |  | N: Nominal | B: Broad (64 economies) | XM: Euro area |  |  |  |  |  | 882: Index, 2020 = 100 |  |  |  |
| dataflow | BIS:WS_EER(1.0): Effective exchange rates | I |  | N: Nominal | B: Broad (64 economies) | TH: Thailand |  |  |  |  |  | 882: Index, 2020 = 100 |  |  |  |
| dataflow | BIS:WS_EER(1.0): Effective exchange rates | I |  | N: Nominal | B: Broad (64 economies) | PH: Philippines |  |  |  |  |  | 882: Index, 2020 = 100 |  |  |  |
