# Hotel revenue analysis with Power BI

> 🚧 **Work in progress.** The data model and the first dashboard page are done. More pages are coming.

Mini-project for the Business Intelligence course at ESPRIM (4DS2, 2026-2027). It's a team assignment, but I built everything here myself: ETL, model, measures and dashboard.
The client is a fictional hotel chain, *Open Heaven Hotels*. The goal: follow revenue and find where money is lost.

## Questions the dashboard answers

1. How does net revenue move compared with the previous month?
2. How much revenue is lost to cancellations?
3. Which booking channels perform best?
4. Where do guests come from, and which regions bring the most revenue?

## Data

Two Excel files of reservations (2023 and 2024), about **92,000 rows** once merged.
The files came with the course, so they are not in this repo. They also contain guest names.

## ETL in Power Query

The full M code is in [`power-query/`](power-query/). The main steps for the fact table:

- make the 2023 IDs unique before merging (`GUEST-` became `GUEST-2023-`), then combine both years
- drop the phone number column
- fix inconsistent values (`no` / `No` in cancellation status)
- empty extra-service costs become 0
- split "2 Adults, 1 Child" into two number columns
- add an `Is Incoherent` flag: a reservation that is not cancelled but has no check-in date

## Star schema

```mermaid
erDiagram
    Reservations }o--|| Dim_Date : "Booking Date"
    Reservations }o--|| Dim_Geography : Nationality
    Reservations }o--|| Dim_Room : "Room Type"
    Reservations }o--|| Dim_Channel : "Booking Channel"
    Reservations }o--|| Dim_Payment : "Payment Method"
    Reservations }o--|| Dim_StayReason : "Stay Reason"
    Reservations ||--|| Dim_Guest : "Guest ID"
```

`Dim_Date` is a generated calendar (Nov 2022 to Jan 2025). `Dim_Geography` adds a region to each of the 40 nationalities.

## DAX measures

All 9 are in [`dax/measures.dax`](dax/measures.dax). The two most useful ones:

```dax
Revenu Perdu = CALCULATE(SUM(Reservations[Total Amount ($)]), Reservations[Cancellation Status] = "Yes")
Revenu Net Mois Precedent = CALCULATE([Revenu Net], DATEADD(Dim_Date[Date], -1, MONTH))
```

## Dashboard (page 1)

KPI cards, net revenue vs previous month (line), revenue by booking channel, net revenue by region, lost revenue by room type, and a year slicer.

![Dashboard page 1](screenshots/dashboard.png)

## To do

- [ ] Page listing the incoherent reservations
- [ ] Channel and cancellation deep dive

## Tools

Power BI Desktop · Power Query (M) · DAX
