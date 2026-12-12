# Hotel revenue (Power BI)

Work in progress. Business Intelligence project, ESPRIM, 4DS2, fall 2026.

Power BI report for a fictional hotel chain (Open Heaven Hotels). The goal is to follow revenue month by month, see how much is lost to cancellations, compare booking channels and see where guests come from.

![dashboard](screenshots/dashboard.png)

## How it's built

Data: two Excel files of reservations (2023 and 2024), around 92k rows together. They came with the course so I didn't upload them (they also have guest names).

Power Query (code in the `power-query` folder):
- 2023 and 2024 had the same IDs, so I prefixed the 2023 ones before merging
- removed the phone column, fixed the lowercase "no" in the cancellation column, empty extras set to 0
- split the "2 Adults, 1 Child" column into two numbers
- added a flag for reservations that aren't cancelled but have no check-in date (about 4k of them)

Star schema: one fact table `Reservations` and 7 dimensions (date, geography, guest, room, channel, payment, stay reason). I added a region column to the geography table myself.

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

DAX: 9 measures in the `dax` folder (gross, net and lost revenue, previous month, variation, cancellation rate...).

Still to do: a page for the incoherent reservations and a deeper look at cancellations.
