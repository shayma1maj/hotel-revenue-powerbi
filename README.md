# Hotel revenue (Power BI)

Work in progress. Business Intelligence project at ESPRIM (4DS2, fall 2026).

## Context

Open Heaven Hotels is a fictional hotel chain that wants to understand its revenue. The report answers four questions:

1. How does net revenue change from one month to the next?
2. How much money is lost because of cancellations?
3. Which booking channels bring the most revenue?
4. Where do the guests come from?

![dashboard](screenshots/dashboard.png)

## What the dashboard shows

- Gross revenue is 245.85M, but 89.41M of it is lost to cancellations. That's **36% of the revenue**, with a cancellation rate of 38% over about 92k reservations.
- The loss is almost the same on every room type (around 20% each) and every booking channel. So it doesn't come from one channel or one type of room. It looks more like a general problem with the cancellation policy.
- Europe brings by far the most revenue, then Asia.
- Revenue goes up in the middle of 2024, then drops at the end of the period.

## Data

Two Excel files of reservations, one for 2023 and one for 2024, about 92,000 rows together. Each row is a reservation: guest, nationality, room, dates, channel, payment, amount, extras, cancellation, rating...

The files came with the course, so they are not in this repo. They also contain guest names.

## Cleaning in Power Query

The full M code is in the `power-query` folder. On the reservations table:

- **IDs:** both files used the same IDs for different people. I added the year to the 2023 IDs before merging, otherwise two different guests would have been counted as one.
- **Phone numbers:** removed, they are personal data and useless for the analysis.
- **Cancellation column:** some values were "no" and others "No". I normalized them, otherwise the filter would show two different values.
- **Extras:** empty costs set to 0, so the sums work.
- **Number of guests:** written like "2 Adults, 1 Child". I split it into two number columns.
- **Incoherent rows:** I added a flag for reservations that are not cancelled but have no check-in date. There are about 4,000 of them. I keep them but count them separately.

## Data model

A star schema: one fact table (`Reservations`, one row per reservation) and 7 dimensions used to filter it.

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

- `Dim_Date` is a calendar I generated, from November 2022 to January 2025. Time functions like DATEADD need a continuous date table to work.
- `Dim_Geography` adds a region to each of the 40 nationalities, because 40 bars on a chart are unreadable and 7 regions are easy to compare.
- `Dim_Channel` adds whether the channel is online or not.

## DAX measures

The 9 measures are in the `dax` folder. The main ones:

- **Revenu Brut:** total amount plus extra services
- **Revenu Perdu:** amount of the cancelled reservations
- **Revenu Net:** gross minus lost
- **Revenu Net Mois Precedent:** net revenue of the previous month, used to compare with the current one

```dax
Revenu Perdu = CALCULATE(SUM(Reservations[Total Amount ($)]), Reservations[Cancellation Status] = "Yes")
Revenu Net Mois Precedent = CALCULATE([Revenu Net], DATEADD(Dim_Date[Date], -1, MONTH))
```

The others are the variation in %, the cancellation rate, the share of lost revenue, the number of reservations and the number of incoherent rows.

## Things I had to think about

- **Which date to use.** A reservation has a booking date, a check-in date and a check-out date. I linked the calendar to the booking date, so the revenue of a reservation is counted in the month it was booked.
- **Month order.** At first the months on the line chart were in alphabetical order. I had to sort the axis by the "Annee Mois" column.

## Next steps

- [ ] A page listing the incoherent reservations
- [ ] A deeper look at cancellations
