# Hotel revenue (Power BI)

A Power BI report built on two years of hotel bookings (2023 and 2024, about 92,000 reservations) for a fictional hotel group called Open Heaven Hotels. The goal was to understand where revenue is lost, why guests cancel and what the hotel could do about it.

I started this as a Business Intelligence project at ESPRIM (4DS2, fall 2026) and then kept improving it on my own.

![Report demo](docs/demo.gif)

## What I found

* 40.4% of gross revenue is lost. That is $99.3M out of $245.9M, from cancellations and from bookings that never turned into a stay.
* 3,903 bookings in 2024 were marked as not cancelled but have no stay dates. I treated them as no shows or cancellations that were never entered. They hide $9.9M of losses.
* The cancellation rate is about 42% in every segment: channel, room type, payment method and lead time all give the same result. A machine learning model confirms it (AUC 0.51), so no single factor explains cancellations.
* Net revenue grew 9% in 2024. Stays went up 11% while the average daily rate went down 0.7%, so growth came from volume and not from price.
* Europe brings 35% of net revenue, ahead of Asia with 22%.
* With 20% fewer cancellations and a 20% non refundable deposit, the hotel would earn about $35.7M more over two years.

## The report

The report has 10 pages:

1. Overview with the main KPIs
2. Key findings, a one page summary with links to each analysis
3. Hotel performance with room nights, ADR and a 12 month forecast for 2025
4. Revenue and losses
5. Channels and markets
6. Cancellations
7. Guests and satisfaction
8. Simulator to test a cancellation policy and a deposit policy
9. Data quality with the audit of the raw files
10. Monthly tracking, each month against the previous one

There is also a drill through page for each booking channel and a custom tooltip on the monthly charts.

| Overview | Key findings |
|---|---|
| ![](docs/screenshots/01_overview.png) | ![](docs/screenshots/02_key_findings.png) |
| Hotel performance | Simulator |
| ![](docs/screenshots/03_performance.png) | ![](docs/screenshots/08_simulator.png) |
| Cancellations | Data quality |
| ![](docs/screenshots/06_cancellations.png) | ![](docs/screenshots/09_data_quality.png) |

All pages are in [docs/screenshots](docs/screenshots) and in the [PDF export](docs/report.pdf).

## How it is built

Data preparation is done in Power Query. The two yearly files are combined, the cancellation status is cleaned (some values were typed in lowercase), missing extras are set to 0 and the phone numbers are removed because they are invalid and not needed.

The model is a star schema with one fact table (Reservations) and dimensions for date, guest, geography, room, channel, payment and stay reason. The booking date relationship is active and the check in date relationship is used through USERELATIONSHIP for the stay based KPIs.

Some of the Power BI features used:

* DAX measures for hotel KPIs (ADR, room nights sold, lost revenue, cancellation rate) and year over year comparison
* A calculation group to switch between value, year to date, previous year and change vs previous year
* A field parameter to choose the measure shown on the channels page
* What if parameters for the simulator
* Built in forecast on the net revenue line chart
* Row level security with one role per region (Europe and Asia)
* Drill through, report page tooltip and page navigation buttons
* A custom theme

The project is saved in PBIP format, so the report and the model are stored as text files (PBIR and TMDL). This makes changes easy to follow in Git.

## Things I had to think about

* A reservation has a booking date, a check in date and a check out date. I linked the calendar to the booking date, so revenue is counted in the month it was booked. For hotel KPIs like room nights and ADR I use the check in date instead, through an inactive relationship.
* Both files used the same guest IDs for different people, so I added the year to the 2023 IDs before merging. Without that, two guests would have been counted as one.
* At first I counted only declared cancellations as lost revenue (36%). Then I noticed the 3,903 bookings with no stay and no cancellation, all in 2024, exactly in the months where declared cancellations almost disappear. Counting them as lost brings the rate to 40.4%.
* At first the months on the line charts were in alphabetical order. I had to sort the axis by a month number column.

## Python notebook

The notebook in [notebook/hotel_analysis.ipynb](notebook/hotel_analysis.ipynb) checks the data quality, tests with a chi square test and Cramér's V whether any booking characteristic is linked to cancellations, and trains a logistic regression and a random forest. Both models score close to 0.5, which means cancellations look random in this dataset. It also shows that the written reviews do not match the star ratings, so they cannot be used for a sentiment analysis.

## Run it yourself

1. Install Power BI Desktop (recent version, with PBIP support).
2. Get the two data files, `hotel_reservations_2023.xlsx` and `hotel_reservations_2024.xlsx`. They are not included in this repository because they come from course material.
3. Open `Hotel_BI_Portfolio.pbip`.
4. In Transform data, set the `DataFolder` parameter to the folder that contains the two files, then refresh.

For the notebook, put the same two files in a `data` folder next to the notebook.

## Note on the data

The dataset is synthetic. Ratings average 3.00 everywhere and there are only 5 different review texts, assigned at random. The findings above are true for this dataset but should not be read as facts about the real hotel industry.

## Tools

Power BI Desktop, Power Query, DAX, Python (pandas, scikit-learn, scipy, seaborn).

## Author

Shayma Majdoub, engineering student in Data Science and AI at ESPRIM, Tunisia.
[LinkedIn](https://www.linkedin.com/in/shayma-majdoub)
