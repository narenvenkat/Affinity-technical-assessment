# Assignment Solutions

This repository contains solutions for the given programming, scripting, and database tasks.

## 📁 Project Structure

```text
.
├── README.md
├── python/
│   └── product_scraper.py
├── shell/
│   └── sp500_companies.sh
└── sql/
    └── rfam_queries.sql
```

---

# 1. Python — Product Information Extraction

## Description

The Python program extracts product information from the **MDComputers** website based on a search term provided by the user.

The program:

1. Accepts a product search term from the command line.
2. Constructs the MDComputers search URL.
3. Sends an HTTP request to the website.
4. Parses the returned HTML.
5. Extracts relevant product information.
6. Displays the extracted products.

## Prerequisites

* Python 3.9 or later
* Internet connection
* `pip`

## Dependencies

Install the required Python packages:

```bash
pip install requests beautifulsoup4
```

## Installation

Clone the repository:

```bash
git clone <repository-url>
cd <repository-directory>
```

Install dependencies:

```bash
pip install -r requirements.txt
```

If `requirements.txt` is not provided, install them manually:

```bash
pip install requests beautifulsoup4
```

## Running the Program

Run:

```bash
python python/product_scraper.py
```

The program will ask for a search term.

### Example

**Input:**

```text
Enter search term: external hard drive
```

The program constructs a URL similar to:

```text
https://mdcomputers.in/?route=product/search&search=external%20hard%20drive
```

### Example Output

```text
1. Seagate 1TB External Hard Drive
Price: ₹5,999

2. WD 1TB External HDD
Price: ₹6,299
```

> The exact products, prices, and availability may change because the website is dynamic.

## Assumptions and Limitations

* The program requires an active internet connection.
* The scraper depends on the HTML structure of MDComputers.
* Changes to the website's HTML structure may require changes to the parser.
* Product availability and prices can change over time.
* The website may restrict automated requests.
* The program extracts information that is available in the returned HTML.

---


# 2. SQL — Rfam Database

## Description

The SQL solution contains queries for the public **Rfam MySQL database**.

The queries operate on tables such as:

* `family`
* `rfamseq`
* `full_region`

The solution demonstrates SQL concepts including:

* `SELECT`
* `JOIN`
* `WHERE`
* `GROUP BY`
* Aggregate functions
* Filtering and sorting
* Relationships between Rfam tables

## Prerequisites

* MySQL-compatible client
* Internet access to the Rfam public MySQL database
* Appropriate database connection credentials
* Basic knowledge of SQL

## Setup

Connect to the Rfam database using the provided database connection details.

For example:

```bash
mysql -h <host> -u <username> -p <database>
```

Then enter the password when prompted.

Alternatively, the SQL file can be opened and executed using MySQL Workbench or another MySQL client.

## Running the Queries

Open:

```text
sql/rfam_queries.sql
```

Execute each query in a MySQL client.

Example:

```sql
USE <rfam_database>;

SELECT *
FROM family
LIMIT 10;
```

## Assumptions and Limitations

* The queries assume the Rfam schema matches the schema used when developing the solution.
* The public database may experience connection limits or temporary unavailability.
* Database contents may change over time.
* Some queries may take longer depending on database load and indexing.
* Valid Rfam database credentials and connection details are required.

---

## 3. — Unix Shell Scripting

### Product Information

Write a Unix shell script that accepts the URL of an S&P 500 companies CSV dataset, retrieves the data, extracts the company name, headquarters location, and founding year, sorts the records by founding year, and displays the results in a readable tabular format.

**Dataset:**
S&P 500 Companies — constituents.csv

**Dataset URL:**
https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv

### Prerequisites

The following Unix utilities are required:

* Bash
* `curl`
* `awk`
* `sort`
* `mktemp`

On Windows, the script can be run using **Git Bash**.

### Setup

Navigate to the Question 3 directory:

```bash
cd question3
```

Give the script execute permission:

```bash
chmod +x companies.sh
```

### Running the Script

The CSV URL must be supplied as a command-line argument.

```bash
./companies.sh "https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv"
```

The URL is not hard-coded in the script.

### Processing

The script performs the following operations:

1. Validates that a CSV URL has been provided.
2. Downloads the CSV dataset using `curl`.
3. Checks whether the download was successful and the file is not empty.
4. Skips the CSV header.
5. Extracts:

   * **Company Name** — `Security`
   * **Location** — `Headquarters Location`
   * **Founded** — `Founded`
6. Handles quoted CSV fields containing commas.
7. Sorts the records numerically by founding year.
8. Displays the results in a formatted table.
9. Removes the temporary file after processing.

### Example Output

```text
Company                                       Location                            Founded
--------------------------------------------- ----------------------------------- ----------
BNY Mellon                                    New York City, New York             1784
Colgate-Palmolive                             New York City, New York             1806
Berkshire Hathaway                            Omaha, Nebraska                     1839
...
```

The records are displayed in ascending order of founding year.

### Error Handling

The script handles the following basic errors:

* Missing URL argument
* Failed dataset download
* Empty downloaded dataset

For example, running the script without an argument displays:

```text
Usage: ./companies.sh <CSV_URL>
```

### Dependencies

No external programming language or library is required.

The script uses standard Unix utilities:

```text
bash
curl
awk
sort
mktemp
```

### Assumptions and Limitations

* The supplied dataset is expected to contain the columns `Security`, `Headquarters Location`, and `Founded`.
* Records without a numeric founding year are excluded from the sorted output.
* The script uses a temporary file for downloaded data and removes it after processing.
* The script is intended for Unix-like environments such as Linux, macOS, or Git Bash on Windows.


# General Requirements

## Operating System

The solutions can be developed and tested using:

* Windows
* Linux
* macOS

For the Unix shell solution on Windows, use **WSL** or **Git Bash**.

## Internet Access

Internet access is required for:

* Retrieving product information from MDComputers.
* Downloading the S&P 500 CSV dataset.
* Connecting to the public Rfam database.

## Reproducibility

For Python dependencies, install the required packages before execution.

For shell scripting, ensure the required Unix utilities are installed.

For SQL, ensure that the Rfam database connection is available before executing the queries.

---

# Troubleshooting

### Python — Module Not Found

If you encounter:

```text
ModuleNotFoundError: No module named 'requests'
```

Install the dependencies:

```bash
pip install requests beautifulsoup4
```

### Shell Script — Permission Denied

Run:

```bash
chmod +x shell/sp500_companies.sh
```

Then execute the script again.

### Shell Script — Command Not Found

Check whether the required utilities are installed:

```bash
which curl
which awk
which grep
```

### Rfam — Connection Lost

Public database servers may close idle or long-running connections. Reconnect to the database and execute smaller queries where possible.

---

# Notes

These solutions are intended for educational/assignment purposes.

Websites and public databases can change their structure, availability, or access policies. Therefore, the solutions may require modification if the external services change.
