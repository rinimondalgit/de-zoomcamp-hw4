\# Data Engineering Zoomcamp 2026 – Module 4 Homework  

\## Analytics Engineering with dbt



This repository contains my solution for \*\*Module 4 – Analytics Engineering\*\* of the  

\[Data Engineering Zoomcamp 2026](https://github.com/DataTalksClub/data-engineering-zoomcamp).



In this module, we worked with \*\*dbt (Data Build Tool)\*\* to transform NYC Taxi data into analytical models using best practices such as:



\- Staging models

\- Intermediate models

\- Fact tables

\- Tests and validations

\- Documentation generation

\- Model dependencies and lineage



---



\## 📁 Project Structure



de-zoomcamp-hw4/

│

├── models/

│ ├── staging/

│ │ ├── stg\_green\_tripdata.sql

│ │ ├── stg\_yellow\_tripdata.sql

│ │ └── stg\_fhv\_tripdata.sql

│ │

│ ├── intermediate/

│ │ ├── int\_trips\_unioned.sql

│ │ └── int\_trips.sql

│ │

│ └── marts/

│ ├── fct\_trips.sql

│ └── fct\_monthly\_zone\_revenue.sql

│

├── dbt\_project.yml

└── README.md



---



\## 🚀 How to Run the Project



\### 1️⃣ Install dependencies



```bash

dbt deps



2️⃣ Build models

dbt run





To run only the unioned intermediate model and its dependencies:



dbt run --select int\_trips\_unioned



3️⃣ Run tests

dbt test



4️⃣ Generate documentation

dbt docs generate

dbt docs serve



📝 Homework Quiz Answers

Q1



dbt run --select int\_trips\_unioned builds which models?



✔️ stg\_green\_tripdata, stg\_yellow\_tripdata, and int\_trips\_unioned



Explanation: dbt automatically builds upstream dependencies of selected models.



Q2



New value 6 appears in payment\_type. What happens on dbt test?



✔️ dbt fails the test with non-zero exit code



Explanation: The accepted\_values test fails if unexpected values appear.



Q3



Count of records in fct\_monthly\_zone\_revenue



✔️ 14,120



Q4



Zone with highest revenue for Green taxis in 2020



✔️ East Harlem North



Q5



Total trips for Green taxis in October 2019



✔️ 384,624



Q6



Count of records in stg\_fhv\_tripdata (dispatching\_base\_num IS NULL)



✔️ 43,244,693









