# 🐼 Pandas — Complete Notes

> **Goal:** Learn Pandas from beginner to practical Data Analysis level.
> **Prerequisite:** Basic Python
> **Used in:** Data Science, Data Analysis, Machine Learning, AI/ML, Data Cleaning

---

# 📚 Table of Contents

1. [What is Pandas?](#1-what-is-pandas)
2. [Why Do We Need Pandas?](#2-why-do-we-need-pandas)
3. [Installation](#3-installation)
4. [Importing Pandas](#4-importing-pandas)
5. [Series](#5-series)
6. [DataFrame](#6-dataframe)
7. [Creating DataFrames](#7-creating-dataframes)
8. [Reading and Writing Data](#8-reading-and-writing-data)
9. [Inspecting Data](#9-inspecting-data)
10. [Selecting Data](#10-selecting-data)
11. [Filtering Data](#11-filtering-data)
12. [Adding and Updating Data](#12-adding-and-updating-data)
13. [Deleting Data](#13-deleting-data)
14. [Sorting Data](#14-sorting-data)
15. [Missing Values](#15-missing-values)
16. [Duplicate Data](#16-duplicate-data)
17. [Data Types](#17-data-types)
18. [String Operations](#18-string-operations)
19. [Date and Time](#19-date-and-time)
20. [Map, Apply and Transform](#20-map-apply-and-transform)
21. [GroupBy](#21-groupby)
22. [Aggregation](#22-aggregation)
23. [Merge](#23-merge)
24. [Concat](#24-concat)
25. [Join](#25-join)
26. [Reshaping Data](#26-reshaping-data)
27. [Pivot Tables](#27-pivot-tables)
28. [Unique Values](#28-unique-values)
29. [Statistical Operations](#29-statistical-operations)
30. [Correlation and Covariance](#30-correlation-and-covariance)
31. [Large Datasets](#31-large-datasets)
32. [Data Cleaning Workflow](#32-data-cleaning-workflow)
33. [Practical Example](#33-practical-example)
34. [Common Errors](#34-common-errors)
35. [Pandas Cheat Sheet](#35-pandas-cheat-sheet)
36. [What to Learn First](#36-what-to-learn-first)
37. [Practice Questions](#37-practice-questions)
38. [Final Mental Model](#38-final-mental-model)

---

# 1. What is Pandas?

**Pandas** is a Python library used for:

* Data manipulation
* Data cleaning
* Data analysis
* Data transformation
* Data exploration
* Handling structured/tabular data

Pandas is one of the most important libraries in the Python Data Science ecosystem.

### Simple Example

Suppose we have this data:

| Name  | Age | Marks |
| ----- | --: | ----: |
| Rahul |  20 |    85 |
| Priya |  21 |    92 |
| Aman  |  19 |    78 |

We can represent this table using a Pandas `DataFrame`.

```python
import pandas as pd

data = {
    "Name": ["Rahul", "Priya", "Aman"],
    "Age": [20, 21, 19],
    "Marks": [85, 92, 78]
}

df = pd.DataFrame(data)

print(df)
```

Output:

```text
    Name  Age  Marks
0  Rahul   20     85
1  Priya   21     92
2   Aman   19     78
```

---

# 2. Why Do We Need Pandas?

In real-world projects, data is usually not clean.

A dataset can contain:

* Missing values
* Duplicate records
* Incorrect data types
* Unnecessary columns
* Wrong values
* Different formats
* Thousands or millions of rows

Pandas provides functions to handle all of these efficiently.

### Without Pandas

Imagine manually processing:

```text
100,000 rows
50 columns
```

This would be extremely difficult.

### With Pandas

We can perform operations like:

```python
df.dropna()
df.drop_duplicates()
df.sort_values("Marks")
df.groupby("Department")["Salary"].mean()
```

### Pandas is commonly used for:

| Task           | Pandas                                  |
| -------------- | --------------------------------------- |
| Read CSV       | `pd.read_csv()`                       |
| Read Excel     | `pd.read_excel()`                     |
| Select columns | `df[["Name", "Age"]]`                 |
| Filter rows    | Boolean filtering                       |
| Missing values | `isna()`, `fillna()`, `dropna()`  |
| Duplicates     | `duplicated()`, `drop_duplicates()` |
| Sorting        | `sort_values()`                       |
| Grouping       | `groupby()`                           |
| Combining data | `merge()`, `concat()`, `join()`   |
| Statistics     | `mean()`, `median()`, `std()`     |
| Reshaping      | `pivot()`, `melt()`                 |

---

# 3. Installation

Install Pandas using:

```bash
pip install pandas
```

If you are using Jupyter Notebook:

```python
!pip install pandas
```

---

# 4. Importing Pandas

The standard way to import Pandas is:

```python
import pandas as pd
```

`pd` is the conventional alias.

Check the installed version:

```python
print(pd.__version__)
```

---

# 5. Series

A **Series** is a one-dimensional labeled data structure.

Think:

```text
Series = One Column
```

Example:

```python
import pandas as pd

marks = pd.Series([85, 90, 78, 92])

print(marks)
```

Output:

```text
0    85
1    90
2    78
3    92
dtype: int64
```

The left side is the **index**.

---

## 5.1 Custom Index

```python
marks = pd.Series(
    [85, 90, 78],
    index=["Rahul", "Priya", "Aman"]
)

print(marks)
```

Output:

```text
Rahul    85
Priya    90
Aman     78
```

---

## 5.2 Series from Dictionary

```python
marks = {
    "Rahul": 85,
    "Priya": 90,
    "Aman": 78
}

s = pd.Series(marks)
```

---

## 5.3 Series Properties

```python
s.index
s.values
s.dtype
s.shape
s.size
s.name
```

---

## 5.4 Common Series Functions

```python
s.head()
s.tail()
s.sum()
s.mean()
s.median()
s.min()
s.max()
s.std()
s.var()
s.count()
s.nunique()
s.unique()
s.value_counts()
```

---

# 6. DataFrame

A **DataFrame** is a two-dimensional labeled data structure.

Think:

```text
DataFrame = Complete Table
```

Example:

```python
df = pd.DataFrame({
    "Name": ["Rahul", "Priya", "Aman"],
    "Age": [20, 21, 19],
    "Marks": [85, 92, 78]
})
```

Output:

```text
    Name  Age  Marks
0  Rahul   20     85
1  Priya   21     92
2   Aman   19     78
```

---

## Series vs DataFrame

```text
Series
   ↓
One-dimensional
   ↓
One column

DataFrame
   ↓
Two-dimensional
   ↓
Multiple rows + columns
```

---

# 7. Creating DataFrames

## 7.1 From Dictionary

```python
df = pd.DataFrame({
    "Name": ["Rahul", "Priya", "Aman"],
    "Age": [20, 21, 19],
    "Marks": [85, 92, 78]
})
```

---

## 7.2 From List of Lists

```python
data = [
    ["Rahul", 20, 85],
    ["Priya", 21, 92],
    ["Aman", 19, 78]
]

df = pd.DataFrame(
    data,
    columns=["Name", "Age", "Marks"]
)
```

---

## 7.3 From NumPy Array

```python
import numpy as np

arr = np.array([
    [1, 2],
    [3, 4]
])

df = pd.DataFrame(
    arr,
    columns=["A", "B"]
)
```

---

## 7.4 Empty DataFrame

```python
df = pd.DataFrame()
```

---

# 8. Reading and Writing Data

One of the biggest reasons Pandas is useful is its ability to work with different file formats.

---

## 8.1 CSV

### Read CSV

```python
df = pd.read_csv("data.csv")
```

### Write CSV

```python
df.to_csv("output.csv", index=False)
```

`index=False` prevents Pandas from writing the DataFrame index as an extra column.

---

## 8.2 Excel

Read:

```python
df = pd.read_excel("data.xlsx")
```

Write:

```python
df.to_excel("output.xlsx", index=False)
```

---

## 8.3 JSON

Read:

```python
df = pd.read_json("data.json")
```

Write:

```python
df.to_json("output.json")
```

---

## 8.4 SQL

```python
df = pd.read_sql(query, connection)
```

---

## Important Reading Functions

```python
pd.read_csv()
pd.read_excel()
pd.read_json()
pd.read_sql()
pd.read_html()
```

---

# 9. Inspecting Data

After loading a dataset, the **first thing you should do is inspect it**.

Do not immediately start modifying the data.

---

## 9.1 `head()`

Shows the first 5 rows.

```python
df.head()
```

Custom number:

```python
df.head(10)
```

---

## 9.2 `tail()`

Shows the last 5 rows.

```python
df.tail()
```

Custom:

```python
df.tail(10)
```

---

## 9.3 `shape`

Returns:

```text
(rows, columns)
```

Example:

```python
df.shape
```

Output:

```text
(1000, 8)
```

Meaning:

```text
1000 rows
8 columns
```

---

## 9.4 `columns`

```python
df.columns
```

Returns all column names.

---

## 9.5 `index`

```python
df.index
```

---

## 9.6 `dtypes`

```python
df.dtypes
```

Shows the data type of every column.

---

## 9.7 `info()`

```python
df.info()
```

Very important.

It shows:

* Number of rows
* Column names
* Non-null values
* Data types
* Memory usage

---

## 9.8 `describe()`

```python
df.describe()
```

Provides statistical information such as:

```text
count
mean
std
min
25%
50%
75%
max
```

For all columns:

```python
df.describe(include="all")
```

---

# 10. Selecting Data

Data selection is one of the most important Pandas concepts.

---

## 10.1 Select One Column

```python
df["Name"]
```

Returns a Series.

---

## 10.2 Select Multiple Columns

```python
df[["Name", "Marks"]]
```

Returns a DataFrame.

### Important

```python
df["Name"]      # Series

df[["Name"]]    # DataFrame
```

---

# 10.3 `loc`

`loc` means **label-based selection**.

```python
df.loc[0]
```

Select rows:

```python
df.loc[0:2]
```

Select rows and columns:

```python
df.loc[0:2, ["Name", "Marks"]]
```

---

# 10.4 `iloc`

`iloc` means **integer-position based selection**.

```python
df.iloc[0]
```

First 3 rows:

```python
df.iloc[0:3]
```

First 2 rows and first 2 columns:

```python
df.iloc[0:2, 0:2]
```

---

## `loc` vs `iloc`

```text
loc
↓
Uses labels

iloc
↓
Uses integer positions
```

Example:

```python
df.loc[5]
```

Means:

> Select the row whose index label is 5.

```python
df.iloc[5]
```

Means:

> Select the sixth row by position.

---

# 11. Filtering Data

Filtering means selecting rows based on conditions.

Example:

```python
df = pd.DataFrame({
    "Name": ["A", "B", "C", "D"],
    "Age": [18, 22, 20, 25],
    "Marks": [75, 92, 65, 88]
})
```

---

## 11.1 Marks Greater Than 80

```python
df[df["Marks"] > 80]
```

---

## 11.2 Age Less Than 21

```python
df[df["Age"] < 21]
```

---

## 11.3 Multiple Conditions

### AND

```python
df[
    (df["Age"] > 18) &
    (df["Marks"] > 80)
]
```

### OR

```python
df[
    (df["Age"] > 22) |
    (df["Marks"] > 90)
]
```

### NOT

```python
df[
    ~(df["Age"] > 20)
]
```

### Important

With Pandas:

```text
AND → &
OR  → |
NOT → ~
```

Do **not** normally use:

```python
and
or
not
```

with Pandas Series conditions.

---

## 11.4 `isin()`

Select values from a list:

```python
df[
    df["Name"].isin(["A", "C"])
]
```

---

## 11.5 `between()`

```python
df[
    df["Age"].between(18, 21)
]
```

---

## 11.6 `query()`

```python
df.query("Age > 20")
```

Multiple conditions:

```python
df.query("Age > 20 and Marks > 80")
```

---

# 12. Adding and Updating Data

---

## 12.1 Add a New Column

```python
df["Passed"] = df["Marks"] >= 40
```

---

## 12.2 Add Calculated Column

```python
df["Bonus"] = df["Marks"] + 5
```

---

## 12.3 Update a Column

```python
df["Marks"] = df["Marks"] + 5
```

---

## 12.4 Update a Specific Value

Using `loc`:

```python
df.loc[0, "Marks"] = 95
```

Using `at`:

```python
df.at[0, "Marks"] = 95
```

---

## 12.5 Conditional Update

Example:

```python
df.loc[df["Marks"] < 40, "Result"] = "Fail"
```

---

# 13. Deleting Data

## 13.1 Delete Column

```python
df.drop("Age", axis=1)
```

Better:

```python
df = df.drop("Age", axis=1)
```

---

## 13.2 Delete Multiple Columns

```python
df = df.drop(
    ["Age", "Bonus"],
    axis=1
)
```

---

## 13.3 Delete Row

```python
df = df.drop(0)
```

Multiple rows:

```python
df = df.drop([0, 2])
```

---

## 13.4 `axis`

Remember:

```text
axis=0 → rows
axis=1 → columns
```

---

# 14. Sorting Data

## Ascending

```python
df.sort_values("Marks")
```

---

## Descending

```python
df.sort_values(
    "Marks",
    ascending=False
)
```

---

## Multiple Columns

```python
df.sort_values(
    ["Age", "Marks"],
    ascending=[True, False]
)
```

---

## Sort Index

```python
df.sort_index()
```

---

# 15. Missing Values

Missing values are extremely common in real datasets.

Example:

```text
Name    Age    Marks
A       20     85
B       NaN    90
C       19     NaN
```

Pandas usually represents missing numerical values as:

```python
NaN
```

---

## 15.1 Detect Missing Values

```python
df.isna()
```

Count missing values:

```python
df.isna().sum()
```

Alternative:

```python
df.isnull().sum()
```

---

## 15.2 Remove Missing Rows

```python
df.dropna()
```

Remove rows where all values are missing:

```python
df.dropna(how="all")
```

---

## 15.3 Fill Missing Values

Fill with zero:

```python
df.fillna(0)
```

Fill with mean:

```python
df["Age"] = df["Age"].fillna(
    df["Age"].mean()
)
```

Fill with median:

```python
df["Age"] = df["Age"].fillna(
    df["Age"].median()
)
```

Fill with mode:

```python
df["Department"] = df["Department"].fillna(
    df["Department"].mode()[0]
)
```

---

## 15.4 Forward Fill

```python
df.ffill()
```

Uses the previous available value.

---

## 15.5 Backward Fill

```python
df.bfill()
```

Uses the next available value.

---

## Which Method Should You Use?

```text
Numerical data
    ↓
mean / median

Categorical data
    ↓
mode

Time-series data
    ↓
ffill / bfill

Rows with unusable data
    ↓
dropna()
```

---

# 16. Duplicate Data

Duplicate records can affect analysis.

---

## 16.1 Check Duplicates

```python
df.duplicated()
```

Count duplicates:

```python
df.duplicated().sum()
```

---

## 16.2 Remove Duplicates

```python
df = df.drop_duplicates()
```

---

## 16.3 Based on Specific Column

```python
df = df.drop_duplicates(
    subset=["Email"]
)
```

---

## 16.4 Keep Last Duplicate

```python
df = df.drop_duplicates(
    subset=["Email"],
    keep="last"
)
```

---

# 17. Data Types

Common Pandas data types:

```text
int64
float64
object
string
bool
datetime64
category
```

Check:

```python
df.dtypes
```

---

## 17.1 Convert Data Type

```python
df["Age"] = df["Age"].astype(int)
```

String:

```python
df["Name"] = df["Name"].astype("string")
```

Category:

```python
df["Department"] = df["Department"].astype("category")
```

---

## 17.2 Numeric Conversion

Useful when data contains invalid values.

```python
df["Salary"] = pd.to_numeric(
    df["Salary"],
    errors="coerce"
)
```

`errors="coerce"` converts invalid values into `NaN`.

---

# 18. String Operations

Pandas provides the `.str` accessor for string operations.

Example:

```python
df["Name"].str.upper()
```

---

## Important String Functions

```python
.str.lower()
.str.upper()
.str.title()
.str.capitalize()
.str.strip()
.str.len()
.str.contains()
.str.startswith()
.str.endswith()
.str.replace()
.str.split()
.str.extract()
```

---

## Examples

### Lowercase

```python
df["Name"] = df["Name"].str.lower()
```

### Uppercase

```python
df["Name"] = df["Name"].str.upper()
```

### Remove Extra Spaces

```python
df["Name"] = df["Name"].str.strip()
```

### Search Text

```python
df[
    df["Name"].str.contains(
        "rahul",
        case=False,
        na=False
    )
]
```

### Replace

```python
df["City"] = df["City"].str.replace(
    "BBSR",
    "Bhubaneswar",
    regex=False
)
```

### Split

```python
df["FullName"].str.split(" ")
```

---

# 19. Date and Time

Pandas has powerful datetime functionality.

---

## 19.1 Convert to Datetime

```python
df["Date"] = pd.to_datetime(
    df["Date"]
)
```

---

## 19.2 Extract Year

```python
df["Year"] = df["Date"].dt.year
```

---

## 19.3 Extract Month

```python
df["Month"] = df["Date"].dt.month
```

---

## 19.4 Extract Day

```python
df["Day"] = df["Date"].dt.day
```

---

## 19.5 Day Name

```python
df["DayName"] = df["Date"].dt.day_name()
```

---

## Other Useful `.dt` Operations

```python
.dt.year
.dt.month
.dt.day
.dt.hour
.dt.minute
.dt.second
.dt.dayofweek
.dt.quarter
.dt.day_name()
```

---

## 19.6 Filter Dates

```python
df[
    df["Date"] >= "2026-01-01"
]
```

---

## 19.7 Date Difference

```python
df["Days"] = (
    df["EndDate"] -
    df["StartDate"]
).dt.days
```

---

# 20. Map, Apply and Transform

These are used for custom transformations.

---

# 20.1 `map()`

Usually used with a Series.

Example:

```python
df["Gender"] = df["Gender"].map({
    "M": "Male",
    "F": "Female"
})
```

---

# 20.2 `apply()`

Apply a function to data.

Example:

```python
df["Marks"] = df["Marks"].apply(
    lambda x: x + 5
)
```

---

## Custom Function

```python
def grade(mark):

    if mark >= 90:
        return "A"

    elif mark >= 75:
        return "B"

    elif mark >= 60:
        return "C"

    else:
        return "D"
```

Apply:

```python
df["Grade"] = df["Marks"].apply(grade)
```

---

## `apply()` Row-wise

```python
df.apply(
    lambda row: row["Marks"] + row["Bonus"],
    axis=1
)
```

Remember:

```text
axis=0 → column-wise
axis=1 → row-wise
```

---

# 20.3 `transform()`

`transform()` is useful when the result needs to have the same shape as the original data.

Example:

```python
df["DepartmentAverage"] = (
    df.groupby("Department")["Salary"]
      .transform("mean")
)
```

Unlike a normal `groupby().mean()`, `transform()` returns a value aligned with every original row.

---

# 21. GroupBy

`groupby()` is one of the **most important Pandas concepts**.

The basic idea is:

```text
Split → Apply → Combine
```

Example:

```python
df.groupby("Department")["Salary"].mean()
```

Meaning:

```text
1. Split employees by Department
2. Calculate salary mean
3. Combine the results
```

---

## 21.1 Sum

```python
df.groupby("Department")["Salary"].sum()
```

---

## 21.2 Mean

```python
df.groupby("Department")["Salary"].mean()
```

---

## 21.3 Minimum

```python
df.groupby("Department")["Salary"].min()
```

---

## 21.4 Maximum

```python
df.groupby("Department")["Salary"].max()
```

---

## 21.5 Count

```python
df.groupby("Department")["Salary"].count()
```

---

## 21.6 Multiple Aggregations

```python
df.groupby("Department")["Salary"].agg(
    ["mean", "min", "max", "count"]
)
```

---

## 21.7 Multiple Grouping Columns

```python
df.groupby(
    ["Department", "Gender"]
)["Salary"].mean()
```

---

## 21.8 Named Aggregations

```python
df.groupby("Department").agg(
    average_salary=("Salary", "mean"),
    maximum_salary=("Salary", "max"),
    employee_count=("Salary", "count")
)
```

---

# 22. Aggregation

Aggregation means reducing multiple values into summary values.

Common aggregation functions:

```python
sum()
mean()
median()
min()
max()
count()
std()
var()
prod()
```

---

## Example

```python
df["Salary"].mean()
```

Multiple:

```python
df["Salary"].agg([
    "mean",
    "median",
    "min",
    "max"
])
```

---

# 23. Merge

`merge()` is used to combine related DataFrames.

It is similar to **SQL JOIN**.

Example:

```python
students = pd.DataFrame({
    "StudentID": [1, 2, 3],
    "Name": ["A", "B", "C"]
})

marks = pd.DataFrame({
    "StudentID": [1, 2, 3],
    "Marks": [85, 90, 78]
})
```

Merge:

```python
result = pd.merge(
    students,
    marks,
    on="StudentID"
)
```

Result:

```text
   StudentID Name  Marks
0          1    A     85
1          2    B     90
2          3    C     78
```

---

## Types of Merge

### Inner

```python
pd.merge(
    df1,
    df2,
    how="inner"
)
```

Only matching records.

---

### Left

```python
pd.merge(
    df1,
    df2,
    how="left"
)
```

All records from left DataFrame.

---

### Right

```python
pd.merge(
    df1,
    df2,
    how="right"
)
```

All records from right DataFrame.

---

### Outer

```python
pd.merge(
    df1,
    df2,
    how="outer"
)
```

All records from both DataFrames.

---

## Merge Summary

```text
inner → matching records
left  → everything from left
right → everything from right
outer → everything from both
```

---

# 24. Concat

`concat()` is used to combine DataFrames.

---

## 24.1 Vertical Concatenation

Stack rows:

```python
result = pd.concat(
    [df1, df2],
    axis=0,
    ignore_index=True
)
```

Think:

```text
df1
 ↓
df2
 ↓
result
```

---

## 24.2 Horizontal Concatenation

Place DataFrames side by side:

```python
result = pd.concat(
    [df1, df2],
    axis=1
)
```

---

# 25. Join

`join()` is often used when working with indexes.

```python
result = df1.join(df2)
```

---

## Merge vs Join vs Concat

```text
merge
  ↓
Combine based on common columns/keys

join
  ↓
Usually combine using indexes

concat
  ↓
Stack DataFrames together
```

---

# 26. Reshaping Data

Reshaping means changing the structure of the DataFrame.

Important functions:

```python
pivot()
pivot_table()
melt()
stack()
unstack()
```

---

# 26.1 `pivot()`

Example:

```python
df.pivot(
    index="Date",
    columns="Product",
    values="Sales"
)
```

---

# 26.2 `melt()`

Converts wide data into long format.

Example:

```python
pd.melt(
    df,
    id_vars=["Name"],
    value_vars=["Math", "Science"]
)
```

Conceptually:

```text
Wide
 ↓
Melt
 ↓
Long
```

---

# 26.3 `stack()`

```python
df.stack()
```

---

# 26.4 `unstack()`

```python
df.unstack()
```

---

# 27. Pivot Tables

Pivot tables are very useful for summarizing data.

```python
pd.pivot_table(
    df,
    values="Sales",
    index="Department",
    columns="Month",
    aggfunc="sum"
)
```

Multiple aggregations:

```python
pd.pivot_table(
    df,
    values="Sales",
    index="Department",
    aggfunc=["sum", "mean"]
)
```

---

# 28. Unique Values

There are three very important functions:

```python
unique()
nunique()
value_counts()
```

---

## 28.1 `unique()`

Returns unique values.

```python
df["Department"].unique()
```

---

## 28.2 `nunique()`

Returns number of unique values.

```python
df["Department"].nunique()
```

---

## 28.3 `value_counts()`

Counts each unique value.

```python
df["Department"].value_counts()
```

Example:

```text
CSE    50
ECE    30
EEE    20
```

---

## Percentage

```python
df["Department"].value_counts(
    normalize=True
)
```

---

# 29. Statistical Operations

Pandas provides many statistical functions.

---

## Mean

```python
df["Marks"].mean()
```

---

## Median

```python
df["Marks"].median()
```

---

## Mode

```python
df["Marks"].mode()
```

---

## Minimum

```python
df["Marks"].min()
```

---

## Maximum

```python
df["Marks"].max()
```

---

## Sum

```python
df["Marks"].sum()
```

---

## Count

```python
df["Marks"].count()
```

---

## Standard Deviation

```python
df["Marks"].std()
```

---

## Variance

```python
df["Marks"].var()
```

---

## Quantile

```python
df["Marks"].quantile(0.25)
```

```python
df["Marks"].quantile(0.50)
```

```python
df["Marks"].quantile(0.75)
```

---

# 30. Correlation and Covariance

## 30.1 Correlation

Correlation measures the strength and direction of a linear relationship between variables.

Example:

```python
df["Age"].corr(
    df["Salary"]
)
```

For the whole DataFrame:

```python
df.corr(
    numeric_only=True
)
```

Correlation generally ranges between:

```text
-1 and +1
```

Interpretation:

```text
+1 → strong positive relationship
 0 → little/no linear relationship
-1 → strong negative relationship
```

### Important

```text
Correlation ≠ Causation
```

A correlation does not prove that one variable causes another.

---

## 30.2 Covariance

```python
df["Age"].cov(
    df["Salary"]
)
```

---

# 31. Large Datasets

Large datasets can consume a lot of memory.

Instead of loading everything at once:

```python
df = pd.read_csv("large.csv")
```

you can use chunks:

```python
for chunk in pd.read_csv(
    "large.csv",
    chunksize=10000
):

    print(chunk.shape)
```

This processes the dataset in smaller pieces.

---

# 32. Data Cleaning Workflow

This is one of the most important practical workflows to remember.

---

## Step 1 — Import

```python
import pandas as pd
```

---

## Step 2 — Load

```python
df = pd.read_csv(
    "data.csv"
)
```

---

## Step 3 — Inspect

```python
df.head()

df.shape

df.info()

df.describe()
```

---

## Step 4 — Check Missing Values

```python
df.isna().sum()
```

---

## Step 5 — Check Duplicates

```python
df.duplicated().sum()
```

---

## Step 6 — Fix Data Types

```python
df["Age"] = pd.to_numeric(
    df["Age"],
    errors="coerce"
)
```

---

## Step 7 — Clean Strings

```python
df["Name"] = (
    df["Name"]
    .str.strip()
    .str.title()
)
```

---

## Step 8 — Handle Missing Values

```python
df["Age"] = df["Age"].fillna(
    df["Age"].median()
)
```

---

## Step 9 — Remove Duplicates

```python
df = df.drop_duplicates()
```

---

## Step 10 — Filter Data

```python
df = df[
    df["Age"] >= 18
]
```

---

## Step 11 — Analyze

```python
df.groupby(
    "Department"
)["Salary"].mean()
```

---

## Step 12 — Save

```python
df.to_csv(
    "cleaned_data.csv",
    index=False
)
```

---

## The Complete Pipeline

```text
Raw Data
   ↓
Load
   ↓
Inspect
   ↓
Clean
   ↓
Transform
   ↓
Analyze
   ↓
Visualize
   ↓
Machine Learning
```

---

# 33. Practical Example

Let's create a small student dataset.

```python
import pandas as pd

df = pd.DataFrame({
    "Name": [
        "Rahul",
        "Priya",
        "Aman",
        "Sneha",
        "Rahul"
    ],

    "Age": [
        20,
        21,
        19,
        None,
        20
    ],

    "Department": [
        "CSE",
        "ECE",
        "CSE",
        "CSE",
        "CSE"
    ],

    "Marks": [
        85,
        92,
        78,
        88,
        85
    ]
})
```

---

## Step 1 — Inspect

```python
print(df.head())

print(df.info())

print(df.describe())
```

---

## Step 2 — Check Missing Values

```python
print(
    df.isna().sum()
)
```

Fill missing age:

```python
df["Age"] = df["Age"].fillna(
    df["Age"].median()
)
```

---

## Step 3 — Remove Duplicates

```python
df = df.drop_duplicates()
```

---

## Step 4 — Create Grade

```python
def grade(mark):

    if mark >= 90:
        return "A"

    elif mark >= 80:
        return "B"

    elif mark >= 70:
        return "C"

    else:
        return "D"
```

Apply:

```python
df["Grade"] = df["Marks"].apply(
    grade
)
```

---

## Step 5 — Find High Scorers

```python
high_scorers = df[
    df["Marks"] >= 85
]
```

---

## Step 6 — Department Average

```python
department_avg = (
    df
    .groupby("Department")["Marks"]
    .mean()
)
```

---

## Step 7 — Sort Students

```python
df = df.sort_values(
    "Marks",
    ascending=False
)
```

---

## Step 8 — Save Dataset

```python
df.to_csv(
    "student_analysis.csv",
    index=False
)
```

---

# 34. Common Errors

## Error 1 — Using `and`

### ❌ Wrong

```python
df[
    (df["Age"] > 18) and
    (df["Marks"] > 80)
]
```

### ✅ Correct

```python
df[
    (df["Age"] > 18) &
    (df["Marks"] > 80)
]
```

---

# Error 2 — Using Wrong Brackets

### ❌ Wrong

```python
df["Name", "Marks"]
```

### ✅ Correct

```python
df[["Name", "Marks"]]
```

---

# Error 3 — Confusing `loc` and `iloc`

Remember:

```text
loc
↓
label

iloc
↓
position
```

---

# Error 4 — Chained Assignment

Avoid:

```python
df[
    df["Age"] > 18
]["Marks"] = 100
```

Use:

```python
df.loc[
    df["Age"] > 18,
    "Marks"
] = 100
```

---

# Error 5 — Numbers Stored as Strings

Suppose:

```text
"100"
"200"
"300"
```

These may be strings instead of numbers.

Convert:

```python
df["Salary"] = pd.to_numeric(
    df["Salary"],
    errors="coerce"
)
```

---

# 35. Pandas Cheat Sheet

## Import

```python
import pandas as pd
```

---

## Create

```python
pd.Series()
pd.DataFrame()
```

---

## Read

```python
pd.read_csv()
pd.read_excel()
pd.read_json()
pd.read_sql()
```

---

## Write

```python
df.to_csv()
df.to_excel()
df.to_json()
```

---

## Inspect

```python
df.head()
df.tail()
df.info()
df.describe()
df.shape
df.columns
df.index
df.dtypes
df.values
```

---

## Select

```python
df["column"]

df[["column1", "column2"]]

df.loc[]

df.iloc[]
```

---

## Filter

```python
df[df["column"] > value]

df[df["column"].isin(values)]

df[df["column"].between(a, b)]

df.query()
```

---

## Missing Values

```python
df.isna()

df.isna().sum()

df.dropna()

df.fillna()

df.ffill()

df.bfill()
```

---

## Duplicates

```python
df.duplicated()

df.drop_duplicates()
```

---

## Sort

```python
df.sort_values()

df.sort_index()
```

---

## Modify

```python
df["new_column"] = ...

df.rename()

df.drop()

df.astype()
```

---

## Strings

```python
.str.lower()

.str.upper()

.str.title()

.str.strip()

.str.replace()

.str.contains()

.str.startswith()

.str.endswith()

.str.split()
```

---

## Dates

```python
pd.to_datetime()

.dt.year

.dt.month

.dt.day

.dt.day_name()
```

---

## Transformation

```python
.map()

.apply()

.transform()
```

---

## Grouping

```python
.groupby()

.agg()
```

---

## Combining

```python
pd.merge()

pd.concat()

df.join()
```

---

## Reshaping

```python
df.pivot()

pd.pivot_table()

pd.melt()

df.stack()

df.unstack()
```

---

## Statistics

```python
.sum()

.mean()

.median()

.mode()

.min()

.max()

.std()

.var()

.quantile()

.corr()

.cov()
```

---

## Unique Values

```python
.unique()

.nunique()

.value_counts()
```

---

# 36. What to Learn First

Do **not** try to memorize every Pandas function.

Follow this order.

---

## 🟢 Level 1 — Foundation

Learn:

```text
What is Pandas?
Series
DataFrame
Creating DataFrames
Reading CSV
head()
tail()
shape
columns
dtypes
info()
describe()
```

---

## 🟡 Level 2 — Selection

Learn:

```text
Column selection
loc
iloc
Boolean filtering
isin()
between()
query()
```

---

## 🟠 Level 3 — Data Cleaning

Learn:

```text
Missing values
isna()
dropna()
fillna()
Duplicates
drop_duplicates()
Data types
astype()
to_numeric()
String cleaning
Date conversion
```

---

## 🔵 Level 4 — Transformation

Learn:

```text
Adding columns
Updating values
map()
apply()
transform()
Sorting
```

---

## 🟣 Level 5 — Analysis

Learn:

```text
groupby()
agg()
value_counts()
Statistics
Correlation
Pivot tables
```

---

## 🔴 Level 6 — Advanced

Learn:

```text
merge()
join()
concat()
pivot()
melt()
stack()
unstack()
Large datasets
Performance optimization
```

---

# 37. Practice Questions

## 🟢 Beginner

1. Create a Series containing 5 numbers.
2. Create a DataFrame with `Name`, `Age`, and `Marks`.
3. Print the first 5 rows.
4. Print the last 3 rows.
5. Find the shape of a DataFrame.
6. Print all column names.
7. Print only the `Name` column.
8. Print `Name` and `Marks`.
9. Find the mean of `Marks`.
10. Find the maximum `Marks`.

---

## 🟡 Intermediate

11. Filter students with marks greater than 80.
12. Filter students between age 18 and 22.
13. Find students from the CSE department.
14. Sort students by marks in descending order.
15. Add a `Passed` column.
16. Create a `Grade` column using `apply()`.
17. Find duplicate rows.
18. Remove duplicate rows.
19. Find missing values.
20. Fill missing numerical values with the median.

---

## 🟠 GroupBy Practice

21. Find average marks by department.
22. Find maximum salary by department.
23. Count employees in each department.
24. Find average salary by department and gender.
25. Find minimum and maximum marks by department.

---

## 🔵 Merge Practice

26. Create a student DataFrame.
27. Create a marks DataFrame.
28. Merge them using `StudentID`.
29. Try an inner join.
30. Try a left join.
31. Try an outer join.

---

## 🔴 Real-World Practice

32. Load a CSV dataset.
33. Inspect its structure.
34. Find missing values.
35. Find duplicates.
36. Clean column names.
37. Convert incorrect data types.
38. Clean string columns.
39. Analyze numerical columns.
40. Group data by a categorical column.
41. Find the top 10 records.
42. Create a pivot table.
43. Save the cleaned dataset.

---

# 38. Final Mental Model

Think of **Pandas as a tool for working with tables in Python.**

```text
                         PANDAS
                           │
              ┌────────────┴────────────┐
              │                         │
           Series                   DataFrame
              │                         │
        One Column                 Full Table
                                        │
                 ┌──────────────────────┼──────────────────────┐
                 │                      │                      │
              Select                  Clean                Transform
                 │                      │                      │
             loc / iloc            Missing Values         apply()
             Filtering             Duplicates             map()
                 │                 Data Types             sort()
                 │                      │                      │
                 └──────────────────────┼──────────────────────┘
                                        │
                                     Analyze
                                        │
                       ┌────────────────┼────────────────┐
                       │                │                │
                    groupby          Statistics       Pivot
                       │                │                │
                       └────────────────┼────────────────┘
                                        │
                                     Combine
                                        │
                              merge / join / concat
```

---

# ⭐ The 10 Pandas Functions You Should Master First

If you are a beginner, focus on these first:

```python
pd.read_csv()

df.head()

df.info()

df.describe()

df["column"]

df.loc[]

df.iloc[]

df.isna()

df.fillna()

df.groupby()
```

After mastering those, learn:

```python
df.drop_duplicates()

df.sort_values()

df.value_counts()

df.apply()

pd.merge()

pd.concat()

pd.pivot_table()
```

---

# 🧠 Pandas in Data Science

A typical Data Science workflow looks like this:

```text
Raw Dataset
     ↓
   Pandas
     ↓
Load Data
     ↓
Explore Data
     ↓
Clean Data
     ↓
Transform Data
     ↓
Analyze Data
     ↓
Visualize Data
     ↓
Machine Learning
```

Pandas is important because it acts as the bridge between **raw data** and later stages such as:

```text
Data Analysis
     ↓
Data Visualization
     ↓
Feature Engineering
     ↓
Machine Learning
```

---

# 🚀 Quick Rule for Any New Dataset

Whenever you receive a new dataset, start with:

```python
import pandas as pd

df = pd.read_csv("data.csv")

df.head()

df.shape

df.info()

df.describe()

df.isna().sum()

df.duplicated().sum()
```

Then ask:

```text
Is data missing?
        ↓
fillna() / dropna()

Are there duplicates?
        ↓
drop_duplicates()

Are data types wrong?
        ↓
astype() / to_numeric() / to_datetime()

Is text dirty?
        ↓
.str methods

Need filtering?
        ↓
Boolean filtering / query()

Need summary?
        ↓
groupby() / agg()

Need to combine datasets?
        ↓
merge() / join() / concat()

Need to reshape?
        ↓
pivot() / melt()
```

---

# 🎯 Final Summary

Pandas mainly helps you do **5 things**:

```text
1. LOAD
   ↓
   Read data from CSV, Excel, JSON, SQL, etc.

2. EXPLORE
   ↓
   Understand rows, columns, types and statistics.

3. CLEAN
   ↓
   Handle missing values, duplicates and incorrect data.

4. TRANSFORM
   ↓
   Filter, sort, modify, group and reshape data.

5. ANALYZE
   ↓
   Calculate statistics and extract useful information.
```

### Remember:

```text
Series    → One-dimensional data
DataFrame → Two-dimensional table

loc       → Label-based selection
iloc      → Position-based selection

isna()    → Find missing values
fillna()  → Fill missing values
dropna()  → Remove missing values

groupby() → Group and analyze
merge()   → Join related datasets
concat()  → Combine datasets
pivot()   → Reshape data
melt()    → Wide → Long

apply()   → Apply custom function
map()     → Map values
```

> **Don't memorize Pandas. Practice it.**
>
> The goal is not to remember 100+ functions. The goal is to look at a dataset and know **which Pandas operation can solve the proble**

# 🐼 Pandas — Complete Notes

> **Goal:** Learn Pandas from beginner to practical Data Analysis level.
> **Prerequisite:** Basic Python
> **Used in:** Data Science, Data Analysis, Machine Learning, AI/ML, Data Cleaning

---

# 📚 Table of Contents

1. [What is Pandas?](#1-what-is-pandas)
2. [Why Do We Need Pandas?](#2-why-do-we-need-pandas)
3. [Installation](#3-installation)
4. [Importing Pandas](#4-importing-pandas)
5. [Series](#5-series)
6. [DataFrame](#6-dataframe)
7. [Creating DataFrames](#7-creating-dataframes)
8. [Reading and Writing Data](#8-reading-and-writing-data)
9. [Inspecting Data](#9-inspecting-data)
10. [Selecting Data](#10-selecting-data)
11. [Filtering Data](#11-filtering-data)
12. [Adding and Updating Data](#12-adding-and-updating-data)
13. [Deleting Data](#13-deleting-data)
14. [Sorting Data](#14-sorting-data)
15. [Missing Values](#15-missing-values)
16. [Duplicate Data](#16-duplicate-data)
17. [Data Types](#17-data-types)
18. [String Operations](#18-string-operations)
19. [Date and Time](#19-date-and-time)
20. [Map, Apply and Transform](#20-map-apply-and-transform)
21. [GroupBy](#21-groupby)
22. [Aggregation](#22-aggregation)
23. [Merge](#23-merge)
24. [Concat](#24-concat)
25. [Join](#25-join)
26. [Reshaping Data](#26-reshaping-data)
27. [Pivot Tables](#27-pivot-tables)
28. [Unique Values](#28-unique-values)
29. [Statistical Operations](#29-statistical-operations)
30. [Correlation and Covariance](#30-correlation-and-covariance)
31. [Large Datasets](#31-large-datasets)
32. [Data Cleaning Workflow](#32-data-cleaning-workflow)
33. [Practical Example](#33-practical-example)
34. [Common Errors](#34-common-errors)
35. [Pandas Cheat Sheet](#35-pandas-cheat-sheet)
36. [What to Learn First](#36-what-to-learn-first)
37. [Practice Questions](#37-practice-questions)
38. [Final Mental Model](#38-final-mental-model)

---

# 1. What is Pandas?

**Pandas** is a Python library used for:

* Data manipulation
* Data cleaning
* Data analysis
* Data transformation
* Data exploration
* Handling structured/tabular data

Pandas is one of the most important libraries in the Python Data Science ecosystem.

### Simple Example

Suppose we have this data:

| Name  | Age | Marks |
| ----- | --: | ----: |
| Rahul |  20 |    85 |
| Priya |  21 |    92 |
| Aman  |  19 |    78 |

We can represent this table using a Pandas `DataFrame`.

```python
import pandas as pd

data = {
    "Name": ["Rahul", "Priya", "Aman"],
    "Age": [20, 21, 19],
    "Marks": [85, 92, 78]
}

df = pd.DataFrame(data)

print(df)
```

Output:

```text
    Name  Age  Marks
0  Rahul   20     85
1  Priya   21     92
2   Aman   19     78
```

---

# 2. Why Do We Need Pandas?

In real-world projects, data is usually not clean.

A dataset can contain:

* Missing values
* Duplicate records
* Incorrect data types
* Unnecessary columns
* Wrong values
* Different formats
* Thousands or millions of rows

Pandas provides functions to handle all of these efficiently.

### Without Pandas

Imagine manually processing:

```text
100,000 rows
50 columns
```

This would be extremely difficult.

### With Pandas

We can perform operations like:

```python
df.dropna()
df.drop_duplicates()
df.sort_values("Marks")
df.groupby("Department")["Salary"].mean()
```

### Pandas is commonly used for:

| Task           | Pandas                                  |
| -------------- | --------------------------------------- |
| Read CSV       | `pd.read_csv()`                       |
| Read Excel     | `pd.read_excel()`                     |
| Select columns | `df[["Name", "Age"]]`                 |
| Filter rows    | Boolean filtering                       |
| Missing values | `isna()`, `fillna()`, `dropna()`  |
| Duplicates     | `duplicated()`, `drop_duplicates()` |
| Sorting        | `sort_values()`                       |
| Grouping       | `groupby()`                           |
| Combining data | `merge()`, `concat()`, `join()`   |
| Statistics     | `mean()`, `median()`, `std()`     |
| Reshaping      | `pivot()`, `melt()`                 |

---

# 3. Installation

Install Pandas using:

```bash
pip install pandas
```

If you are using Jupyter Notebook:

```python
!pip install pandas
```

---

# 4. Importing Pandas

The standard way to import Pandas is:

```python
import pandas as pd
```

`pd` is the conventional alias.

Check the installed version:

```python
print(pd.__version__)
```

---

# 5. Series

A **Series** is a one-dimensional labeled data structure.

Think:

```text
Series = One Column
```

Example:

```python
import pandas as pd

marks = pd.Series([85, 90, 78, 92])

print(marks)
```

Output:

```text
0    85
1    90
2    78
3    92
dtype: int64
```

The left side is the **index**.

---

## 5.1 Custom Index

```python
marks = pd.Series(
    [85, 90, 78],
    index=["Rahul", "Priya", "Aman"]
)

print(marks)
```

Output:

```text
Rahul    85
Priya    90
Aman     78
```

---

## 5.2 Series from Dictionary

```python
marks = {
    "Rahul": 85,
    "Priya": 90,
    "Aman": 78
}

s = pd.Series(marks)
```

---

## 5.3 Series Properties

```python
s.index
s.values
s.dtype
s.shape
s.size
s.name
```

---

## 5.4 Common Series Functions

```python
s.head()
s.tail()
s.sum()
s.mean()
s.median()
s.min()
s.max()
s.std()
s.var()
s.count()
s.nunique()
s.unique()
s.value_counts()
```

---

# 6. DataFrame

A **DataFrame** is a two-dimensional labeled data structure.

Think:

```text
DataFrame = Complete Table
```

Example:

```python
df = pd.DataFrame({
    "Name": ["Rahul", "Priya", "Aman"],
    "Age": [20, 21, 19],
    "Marks": [85, 92, 78]
})
```

Output:

```text
    Name  Age  Marks
0  Rahul   20     85
1  Priya   21     92
2   Aman   19     78
```

---

## Series vs DataFrame

```text
Series
   ↓
One-dimensional
   ↓
One column

DataFrame
   ↓
Two-dimensional
   ↓
Multiple rows + columns
```

---

# 7. Creating DataFrames

## 7.1 From Dictionary

```python
df = pd.DataFrame({
    "Name": ["Rahul", "Priya", "Aman"],
    "Age": [20, 21, 19],
    "Marks": [85, 92, 78]
})
```

---

## 7.2 From List of Lists

```python
data = [
    ["Rahul", 20, 85],
    ["Priya", 21, 92],
    ["Aman", 19, 78]
]

df = pd.DataFrame(
    data,
    columns=["Name", "Age", "Marks"]
)
```

---

## 7.3 From NumPy Array

```python
import numpy as np

arr = np.array([
    [1, 2],
    [3, 4]
])

df = pd.DataFrame(
    arr,
    columns=["A", "B"]
)
```

---

## 7.4 Empty DataFrame

```python
df = pd.DataFrame()
```

---

# 8. Reading and Writing Data

One of the biggest reasons Pandas is useful is its ability to work with different file formats.

---

## 8.1 CSV

### Read CSV

```python
df = pd.read_csv("data.csv")
```

### Write CSV

```python
df.to_csv("output.csv", index=False)
```

`index=False` prevents Pandas from writing the DataFrame index as an extra column.

---

## 8.2 Excel

Read:

```python
df = pd.read_excel("data.xlsx")
```

Write:

```python
df.to_excel("output.xlsx", index=False)
```

---

## 8.3 JSON

Read:

```python
df = pd.read_json("data.json")
```

Write:

```python
df.to_json("output.json")
```

---

## 8.4 SQL

```python
df = pd.read_sql(query, connection)
```

---

## Important Reading Functions

```python
pd.read_csv()
pd.read_excel()
pd.read_json()
pd.read_sql()
pd.read_html()
```

---

# 9. Inspecting Data

After loading a dataset, the **first thing you should do is inspect it**.

Do not immediately start modifying the data.

---

## 9.1 `head()`

Shows the first 5 rows.

```python
df.head()
```

Custom number:

```python
df.head(10)
```

---

## 9.2 `tail()`

Shows the last 5 rows.

```python
df.tail()
```

Custom:

```python
df.tail(10)
```

---

## 9.3 `shape`

Returns:

```text
(rows, columns)
```

Example:

```python
df.shape
```

Output:

```text
(1000, 8)
```

Meaning:

```text
1000 rows
8 columns
```

---

## 9.4 `columns`

```python
df.columns
```

Returns all column names.

---

## 9.5 `index`

```python
df.index
```

---

## 9.6 `dtypes`

```python
df.dtypes
```

Shows the data type of every column.

---

## 9.7 `info()`

```python
df.info()
```

Very important.

It shows:

* Number of rows
* Column names
* Non-null values
* Data types
* Memory usage

---

## 9.8 `describe()`

```python
df.describe()
```

Provides statistical information such as:

```text
count
mean
std
min
25%
50%
75%
max
```

For all columns:

```python
df.describe(include="all")
```

---

# 10. Selecting Data

Data selection is one of the most important Pandas concepts.

---

## 10.1 Select One Column

```python
df["Name"]
```

Returns a Series.

---

## 10.2 Select Multiple Columns

```python
df[["Name", "Marks"]]
```

Returns a DataFrame.

### Important

```python
df["Name"]      # Series

df[["Name"]]    # DataFrame
```

---

# 10.3 `loc`

`loc` means **label-based selection**.

```python
df.loc[0]
```

Select rows:

```python
df.loc[0:2]
```

Select rows and columns:

```python
df.loc[0:2, ["Name", "Marks"]]
```

---

# 10.4 `iloc`

`iloc` means **integer-position based selection**.

```python
df.iloc[0]
```

First 3 rows:

```python
df.iloc[0:3]
```

First 2 rows and first 2 columns:

```python
df.iloc[0:2, 0:2]
```

---

## `loc` vs `iloc`

```text
loc
↓
Uses labels

iloc
↓
Uses integer positions
```

Example:

```python
df.loc[5]
```

Means:

> Select the row whose index label is 5.

```python
df.iloc[5]
```

Means:

> Select the sixth row by position.

---

# 11. Filtering Data

Filtering means selecting rows based on conditions.

Example:

```python
df = pd.DataFrame({
    "Name": ["A", "B", "C", "D"],
    "Age": [18, 22, 20, 25],
    "Marks": [75, 92, 65, 88]
})
```

---

## 11.1 Marks Greater Than 80

```python
df[df["Marks"] > 80]
```

---

## 11.2 Age Less Than 21

```python
df[df["Age"] < 21]
```

---

## 11.3 Multiple Conditions

### AND

```python
df[
    (df["Age"] > 18) &
    (df["Marks"] > 80)
]
```

### OR

```python
df[
    (df["Age"] > 22) |
    (df["Marks"] > 90)
]
```

### NOT

```python
df[
    ~(df["Age"] > 20)
]
```

### Important

With Pandas:

```text
AND → &
OR  → |
NOT → ~
```

Do **not** normally use:

```python
and
or
not
```

with Pandas Series conditions.

---

## 11.4 `isin()`

Select values from a list:

```python
df[
    df["Name"].isin(["A", "C"])
]
```

---

## 11.5 `between()`

```python
df[
    df["Age"].between(18, 21)
]
```

---

## 11.6 `query()`

```python
df.query("Age > 20")
```

Multiple conditions:

```python
df.query("Age > 20 and Marks > 80")
```

---

# 12. Adding and Updating Data

---

## 12.1 Add a New Column

```python
df["Passed"] = df["Marks"] >= 40
```

---

## 12.2 Add Calculated Column

```python
df["Bonus"] = df["Marks"] + 5
```

---

## 12.3 Update a Column

```python
df["Marks"] = df["Marks"] + 5
```

---

## 12.4 Update a Specific Value

Using `loc`:

```python
df.loc[0, "Marks"] = 95
```

Using `at`:

```python
df.at[0, "Marks"] = 95
```

---

## 12.5 Conditional Update

Example:

```python
df.loc[df["Marks"] < 40, "Result"] = "Fail"
```

---

# 13. Deleting Data

## 13.1 Delete Column

```python
df.drop("Age", axis=1)
```

Better:

```python
df = df.drop("Age", axis=1)
```

---

## 13.2 Delete Multiple Columns

```python
df = df.drop(
    ["Age", "Bonus"],
    axis=1
)
```

---

## 13.3 Delete Row

```python
df = df.drop(0)
```

Multiple rows:

```python
df = df.drop([0, 2])
```

---

## 13.4 `axis`

Remember:

```text
axis=0 → rows
axis=1 → columns
```

---

# 14. Sorting Data

## Ascending

```python
df.sort_values("Marks")
```

---

## Descending

```python
df.sort_values(
    "Marks",
    ascending=False
)
```

---

## Multiple Columns

```python
df.sort_values(
    ["Age", "Marks"],
    ascending=[True, False]
)
```

---

## Sort Index

```python
df.sort_index()
```

---

# 15. Missing Values

Missing values are extremely common in real datasets.

Example:

```text
Name    Age    Marks
A       20     85
B       NaN    90
C       19     NaN
```

Pandas usually represents missing numerical values as:

```python
NaN
```

---

## 15.1 Detect Missing Values

```python
df.isna()
```

Count missing values:

```python
df.isna().sum()
```

Alternative:

```python
df.isnull().sum()
```

---

## 15.2 Remove Missing Rows

```python
df.dropna()
```

Remove rows where all values are missing:

```python
df.dropna(how="all")
```

---

## 15.3 Fill Missing Values

Fill with zero:

```python
df.fillna(0)
```

Fill with mean:

```python
df["Age"] = df["Age"].fillna(
    df["Age"].mean()
)
```

Fill with median:

```python
df["Age"] = df["Age"].fillna(
    df["Age"].median()
)
```

Fill with mode:

```python
df["Department"] = df["Department"].fillna(
    df["Department"].mode()[0]
)
```

---

## 15.4 Forward Fill

```python
df.ffill()
```

Uses the previous available value.

---

## 15.5 Backward Fill

```python
df.bfill()
```

Uses the next available value.

---

## Which Method Should You Use?

```text
Numerical data
    ↓
mean / median

Categorical data
    ↓
mode

Time-series data
    ↓
ffill / bfill

Rows with unusable data
    ↓
dropna()
```

---

# 16. Duplicate Data

Duplicate records can affect analysis.

---

## 16.1 Check Duplicates

```python
df.duplicated()
```

Count duplicates:

```python
df.duplicated().sum()
```

---

## 16.2 Remove Duplicates

```python
df = df.drop_duplicates()
```

---

## 16.3 Based on Specific Column

```python
df = df.drop_duplicates(
    subset=["Email"]
)
```

---

## 16.4 Keep Last Duplicate

```python
df = df.drop_duplicates(
    subset=["Email"],
    keep="last"
)
```

---

# 17. Data Types

Common Pandas data types:

```text
int64
float64
object
string
bool
datetime64
category
```

Check:

```python
df.dtypes
```

---

## 17.1 Convert Data Type

```python
df["Age"] = df["Age"].astype(int)
```

String:

```python
df["Name"] = df["Name"].astype("string")
```

Category:

```python
df["Department"] = df["Department"].astype("category")
```

---

## 17.2 Numeric Conversion

Useful when data contains invalid values.

```python
df["Salary"] = pd.to_numeric(
    df["Salary"],
    errors="coerce"
)
```

`errors="coerce"` converts invalid values into `NaN`.

---

# 18. String Operations

Pandas provides the `.str` accessor for string operations.

Example:

```python
df["Name"].str.upper()
```

---

## Important String Functions

```python
.str.lower()
.str.upper()
.str.title()
.str.capitalize()
.str.strip()
.str.len()
.str.contains()
.str.startswith()
.str.endswith()
.str.replace()
.str.split()
.str.extract()
```

---

## Examples

### Lowercase

```python
df["Name"] = df["Name"].str.lower()
```

### Uppercase

```python
df["Name"] = df["Name"].str.upper()
```

### Remove Extra Spaces

```python
df["Name"] = df["Name"].str.strip()
```

### Search Text

```python
df[
    df["Name"].str.contains(
        "rahul",
        case=False,
        na=False
    )
]
```

### Replace

```python
df["City"] = df["City"].str.replace(
    "BBSR",
    "Bhubaneswar",
    regex=False
)
```

### Split

```python
df["FullName"].str.split(" ")
```

---

# 19. Date and Time

Pandas has powerful datetime functionality.

---

## 19.1 Convert to Datetime

```python
df["Date"] = pd.to_datetime(
    df["Date"]
)
```

---

## 19.2 Extract Year

```python
df["Year"] = df["Date"].dt.year
```

---

## 19.3 Extract Month

```python
df["Month"] = df["Date"].dt.month
```

---

## 19.4 Extract Day

```python
df["Day"] = df["Date"].dt.day
```

---

## 19.5 Day Name

```python
df["DayName"] = df["Date"].dt.day_name()
```

---

## Other Useful `.dt` Operations

```python
.dt.year
.dt.month
.dt.day
.dt.hour
.dt.minute
.dt.second
.dt.dayofweek
.dt.quarter
.dt.day_name()
```

---

## 19.6 Filter Dates

```python
df[
    df["Date"] >= "2026-01-01"
]
```

---

## 19.7 Date Difference

```python
df["Days"] = (
    df["EndDate"] -
    df["StartDate"]
).dt.days
```

---

# 20. Map, Apply and Transform

These are used for custom transformations.

---

# 20.1 `map()`

Usually used with a Series.

Example:

```python
df["Gender"] = df["Gender"].map({
    "M": "Male",
    "F": "Female"
})
```

---

# 20.2 `apply()`

Apply a function to data.

Example:

```python
df["Marks"] = df["Marks"].apply(
    lambda x: x + 5
)
```

---

## Custom Function

```python
def grade(mark):

    if mark >= 90:
        return "A"

    elif mark >= 75:
        return "B"

    elif mark >= 60:
        return "C"

    else:
        return "D"
```

Apply:

```python
df["Grade"] = df["Marks"].apply(grade)
```

---

## `apply()` Row-wise

```python
df.apply(
    lambda row: row["Marks"] + row["Bonus"],
    axis=1
)
```

Remember:

```text
axis=0 → column-wise
axis=1 → row-wise
```

---

# 20.3 `transform()`

`transform()` is useful when the result needs to have the same shape as the original data.

Example:

```python
df["DepartmentAverage"] = (
    df.groupby("Department")["Salary"]
      .transform("mean")
)
```

Unlike a normal `groupby().mean()`, `transform()` returns a value aligned with every original row.

---

# 21. GroupBy

`groupby()` is one of the **most important Pandas concepts**.

The basic idea is:

```text
Split → Apply → Combine
```

Example:

```python
df.groupby("Department")["Salary"].mean()
```

Meaning:

```text
1. Split employees by Department
2. Calculate salary mean
3. Combine the results
```

---

## 21.1 Sum

```python
df.groupby("Department")["Salary"].sum()
```

---

## 21.2 Mean

```python
df.groupby("Department")["Salary"].mean()
```

---

## 21.3 Minimum

```python
df.groupby("Department")["Salary"].min()
```

---

## 21.4 Maximum

```python
df.groupby("Department")["Salary"].max()
```

---

## 21.5 Count

```python
df.groupby("Department")["Salary"].count()
```

---

## 21.6 Multiple Aggregations

```python
df.groupby("Department")["Salary"].agg(
    ["mean", "min", "max", "count"]
)
```

---

## 21.7 Multiple Grouping Columns

```python
df.groupby(
    ["Department", "Gender"]
)["Salary"].mean()
```

---

## 21.8 Named Aggregations

```python
df.groupby("Department").agg(
    average_salary=("Salary", "mean"),
    maximum_salary=("Salary", "max"),
    employee_count=("Salary", "count")
)
```

---

# 22. Aggregation

Aggregation means reducing multiple values into summary values.

Common aggregation functions:

```python
sum()
mean()
median()
min()
max()
count()
std()
var()
prod()
```

---

## Example

```python
df["Salary"].mean()
```

Multiple:

```python
df["Salary"].agg([
    "mean",
    "median",
    "min",
    "max"
])
```

---

# 23. Merge

`merge()` is used to combine related DataFrames.

It is similar to **SQL JOIN**.

Example:

```python
students = pd.DataFrame({
    "StudentID": [1, 2, 3],
    "Name": ["A", "B", "C"]
})

marks = pd.DataFrame({
    "StudentID": [1, 2, 3],
    "Marks": [85, 90, 78]
})
```

Merge:

```python
result = pd.merge(
    students,
    marks,
    on="StudentID"
)
```

Result:

```text
   StudentID Name  Marks
0          1    A     85
1          2    B     90
2          3    C     78
```

---

## Types of Merge

### Inner

```python
pd.merge(
    df1,
    df2,
    how="inner"
)
```

Only matching records.

---

### Left

```python
pd.merge(
    df1,
    df2,
    how="left"
)
```

All records from left DataFrame.

---

### Right

```python
pd.merge(
    df1,
    df2,
    how="right"
)
```

All records from right DataFrame.

---

### Outer

```python
pd.merge(
    df1,
    df2,
    how="outer"
)
```

All records from both DataFrames.

---

## Merge Summary

```text
inner → matching records
left  → everything from left
right → everything from right
outer → everything from both
```

---

# 24. Concat

`concat()` is used to combine DataFrames.

---

## 24.1 Vertical Concatenation

Stack rows:

```python
result = pd.concat(
    [df1, df2],
    axis=0,
    ignore_index=True
)
```

Think:

```text
df1
 ↓
df2
 ↓
result
```

---

## 24.2 Horizontal Concatenation

Place DataFrames side by side:

```python
result = pd.concat(
    [df1, df2],
    axis=1
)
```

---

# 25. Join

`join()` is often used when working with indexes.

```python
result = df1.join(df2)
```

---

## Merge vs Join vs Concat

```text
merge
  ↓
Combine based on common columns/keys

join
  ↓
Usually combine using indexes

concat
  ↓
Stack DataFrames together
```

---

# 26. Reshaping Data

Reshaping means changing the structure of the DataFrame.

Important functions:

```python
pivot()
pivot_table()
melt()
stack()
unstack()
```

---

# 26.1 `pivot()`

Example:

```python
df.pivot(
    index="Date",
    columns="Product",
    values="Sales"
)
```

---

# 26.2 `melt()`

Converts wide data into long format.

Example:

```python
pd.melt(
    df,
    id_vars=["Name"],
    value_vars=["Math", "Science"]
)
```

Conceptually:

```text
Wide
 ↓
Melt
 ↓
Long
```

---

# 26.3 `stack()`

```python
df.stack()
```

---

# 26.4 `unstack()`

```python
df.unstack()
```

---

# 27. Pivot Tables

Pivot tables are very useful for summarizing data.

```python
pd.pivot_table(
    df,
    values="Sales",
    index="Department",
    columns="Month",
    aggfunc="sum"
)
```

Multiple aggregations:

```python
pd.pivot_table(
    df,
    values="Sales",
    index="Department",
    aggfunc=["sum", "mean"]
)
```

---

# 28. Unique Values

There are three very important functions:

```python
unique()
nunique()
value_counts()
```

---

## 28.1 `unique()`

Returns unique values.

```python
df["Department"].unique()
```

---

## 28.2 `nunique()`

Returns number of unique values.

```python
df["Department"].nunique()
```

---

## 28.3 `value_counts()`

Counts each unique value.

```python
df["Department"].value_counts()
```

Example:

```text
CSE    50
ECE    30
EEE    20
```

---

## Percentage

```python
df["Department"].value_counts(
    normalize=True
)
```

---

# 29. Statistical Operations

Pandas provides many statistical functions.

---

## Mean

```python
df["Marks"].mean()
```

---

## Median

```python
df["Marks"].median()
```

---

## Mode

```python
df["Marks"].mode()
```

---

## Minimum

```python
df["Marks"].min()
```

---

## Maximum

```python
df["Marks"].max()
```

---

## Sum

```python
df["Marks"].sum()
```

---

## Count

```python
df["Marks"].count()
```

---

## Standard Deviation

```python
df["Marks"].std()
```

---

## Variance

```python
df["Marks"].var()
```

---

## Quantile

```python
df["Marks"].quantile(0.25)
```

```python
df["Marks"].quantile(0.50)
```

```python
df["Marks"].quantile(0.75)
```

---

# 30. Correlation and Covariance

## 30.1 Correlation

Correlation measures the strength and direction of a linear relationship between variables.

Example:

```python
df["Age"].corr(
    df["Salary"]
)
```

For the whole DataFrame:

```python
df.corr(
    numeric_only=True
)
```

Correlation generally ranges between:

```text
-1 and +1
```

Interpretation:

```text
+1 → strong positive relationship
 0 → little/no linear relationship
-1 → strong negative relationship
```

### Important

```text
Correlation ≠ Causation
```

A correlation does not prove that one variable causes another.

---

## 30.2 Covariance

```python
df["Age"].cov(
    df["Salary"]
)
```

---

# 31. Large Datasets

Large datasets can consume a lot of memory.

Instead of loading everything at once:

```python
df = pd.read_csv("large.csv")
```

you can use chunks:

```python
for chunk in pd.read_csv(
    "large.csv",
    chunksize=10000
):

    print(chunk.shape)
```

This processes the dataset in smaller pieces.

---

# 32. Data Cleaning Workflow

This is one of the most important practical workflows to remember.

---

## Step 1 — Import

```python
import pandas as pd
```

---

## Step 2 — Load

```python
df = pd.read_csv(
    "data.csv"
)
```

---

## Step 3 — Inspect

```python
df.head()

df.shape

df.info()

df.describe()
```

---

## Step 4 — Check Missing Values

```python
df.isna().sum()
```

---

## Step 5 — Check Duplicates

```python
df.duplicated().sum()
```

---

## Step 6 — Fix Data Types

```python
df["Age"] = pd.to_numeric(
    df["Age"],
    errors="coerce"
)
```

---

## Step 7 — Clean Strings

```python
df["Name"] = (
    df["Name"]
    .str.strip()
    .str.title()
)
```

---

## Step 8 — Handle Missing Values

```python
df["Age"] = df["Age"].fillna(
    df["Age"].median()
)
```

---

## Step 9 — Remove Duplicates

```python
df = df.drop_duplicates()
```

---

## Step 10 — Filter Data

```python
df = df[
    df["Age"] >= 18
]
```

---

## Step 11 — Analyze

```python
df.groupby(
    "Department"
)["Salary"].mean()
```

---

## Step 12 — Save

```python
df.to_csv(
    "cleaned_data.csv",
    index=False
)
```

---

## The Complete Pipeline

```text
Raw Data
   ↓
Load
   ↓
Inspect
   ↓
Clean
   ↓
Transform
   ↓
Analyze
   ↓
Visualize
   ↓
Machine Learning
```

---

# 33. Practical Example

Let's create a small student dataset.

```python
import pandas as pd

df = pd.DataFrame({
    "Name": [
        "Rahul",
        "Priya",
        "Aman",
        "Sneha",
        "Rahul"
    ],

    "Age": [
        20,
        21,
        19,
        None,
        20
    ],

    "Department": [
        "CSE",
        "ECE",
        "CSE",
        "CSE",
        "CSE"
    ],

    "Marks": [
        85,
        92,
        78,
        88,
        85
    ]
})
```

---

## Step 1 — Inspect

```python
print(df.head())

print(df.info())

print(df.describe())
```

---

## Step 2 — Check Missing Values

```python
print(
    df.isna().sum()
)
```

Fill missing age:

```python
df["Age"] = df["Age"].fillna(
    df["Age"].median()
)
```

---

## Step 3 — Remove Duplicates

```python
df = df.drop_duplicates()
```

---

## Step 4 — Create Grade

```python
def grade(mark):

    if mark >= 90:
        return "A"

    elif mark >= 80:
        return "B"

    elif mark >= 70:
        return "C"

    else:
        return "D"
```

Apply:

```python
df["Grade"] = df["Marks"].apply(
    grade
)
```

---

## Step 5 — Find High Scorers

```python
high_scorers = df[
    df["Marks"] >= 85
]
```

---

## Step 6 — Department Average

```python
department_avg = (
    df
    .groupby("Department")["Marks"]
    .mean()
)
```

---

## Step 7 — Sort Students

```python
df = df.sort_values(
    "Marks",
    ascending=False
)
```

---

## Step 8 — Save Dataset

```python
df.to_csv(
    "student_analysis.csv",
    index=False
)
```

---

# 34. Common Errors

## Error 1 — Using `and`

### ❌ Wrong

```python
df[
    (df["Age"] > 18) and
    (df["Marks"] > 80)
]
```

### ✅ Correct

```python
df[
    (df["Age"] > 18) &
    (df["Marks"] > 80)
]
```

---

# Error 2 — Using Wrong Brackets

### ❌ Wrong

```python
df["Name", "Marks"]
```

### ✅ Correct

```python
df[["Name", "Marks"]]
```

---

# Error 3 — Confusing `loc` and `iloc`

Remember:

```text
loc
↓
label

iloc
↓
position
```

---

# Error 4 — Chained Assignment

Avoid:

```python
df[
    df["Age"] > 18
]["Marks"] = 100
```

Use:

```python
df.loc[
    df["Age"] > 18,
    "Marks"
] = 100
```

---

# Error 5 — Numbers Stored as Strings

Suppose:

```text
"100"
"200"
"300"
```

These may be strings instead of numbers.

Convert:

```python
df["Salary"] = pd.to_numeric(
    df["Salary"],
    errors="coerce"
)
```

---

# 35. Pandas Cheat Sheet

## Import

```python
import pandas as pd
```

---

## Create

```python
pd.Series()
pd.DataFrame()
```

---

## Read

```python
pd.read_csv()
pd.read_excel()
pd.read_json()
pd.read_sql()
```

---

## Write

```python
df.to_csv()
df.to_excel()
df.to_json()
```

---

## Inspect

```python
df.head()
df.tail()
df.info()
df.describe()
df.shape
df.columns
df.index
df.dtypes
df.values
```

---

## Select

```python
df["column"]

df[["column1", "column2"]]

df.loc[]

df.iloc[]
```

---

## Filter

```python
df[df["column"] > value]

df[df["column"].isin(values)]

df[df["column"].between(a, b)]

df.query()
```

---

## Missing Values

```python
df.isna()

df.isna().sum()

df.dropna()

df.fillna()

df.ffill()

df.bfill()
```

---

## Duplicates

```python
df.duplicated()

df.drop_duplicates()
```

---

## Sort

```python
df.sort_values()

df.sort_index()
```

---

## Modify

```python
df["new_column"] = ...

df.rename()

df.drop()

df.astype()
```

---

## Strings

```python
.str.lower()

.str.upper()

.str.title()

.str.strip()

.str.replace()

.str.contains()

.str.startswith()

.str.endswith()

.str.split()
```

---

## Dates

```python
pd.to_datetime()

.dt.year

.dt.month

.dt.day

.dt.day_name()
```

---

## Transformation

```python
.map()

.apply()

.transform()
```

---

## Grouping

```python
.groupby()

.agg()
```

---

## Combining

```python
pd.merge()

pd.concat()

df.join()
```

---

## Reshaping

```python
df.pivot()

pd.pivot_table()

pd.melt()

df.stack()

df.unstack()
```

---

## Statistics

```python
.sum()

.mean()

.median()

.mode()

.min()

.max()

.std()

.var()

.quantile()

.corr()

.cov()
```

---

## Unique Values

```python
.unique()

.nunique()

.value_counts()
```

---

# 36. What to Learn First

Do **not** try to memorize every Pandas function.

Follow this order.

---

## 🟢 Level 1 — Foundation

Learn:

```text
What is Pandas?
Series
DataFrame
Creating DataFrames
Reading CSV
head()
tail()
shape
columns
dtypes
info()
describe()
```

---

## 🟡 Level 2 — Selection

Learn:

```text
Column selection
loc
iloc
Boolean filtering
isin()
between()
query()
```

---

## 🟠 Level 3 — Data Cleaning

Learn:

```text
Missing values
isna()
dropna()
fillna()
Duplicates
drop_duplicates()
Data types
astype()
to_numeric()
String cleaning
Date conversion
```

---

## 🔵 Level 4 — Transformation

Learn:

```text
Adding columns
Updating values
map()
apply()
transform()
Sorting
```

---

## 🟣 Level 5 — Analysis

Learn:

```text
groupby()
agg()
value_counts()
Statistics
Correlation
Pivot tables
```

---

## 🔴 Level 6 — Advanced

Learn:

```text
merge()
join()
concat()
pivot()
melt()
stack()
unstack()
Large datasets
Performance optimization
```

---

# 37. Practice Questions

## 🟢 Beginner

1. Create a Series containing 5 numbers.
2. Create a DataFrame with `Name`, `Age`, and `Marks`.
3. Print the first 5 rows.
4. Print the last 3 rows.
5. Find the shape of a DataFrame.
6. Print all column names.
7. Print only the `Name` column.
8. Print `Name` and `Marks`.
9. Find the mean of `Marks`.
10. Find the maximum `Marks`.

---

## 🟡 Intermediate

11. Filter students with marks greater than 80.
12. Filter students between age 18 and 22.
13. Find students from the CSE department.
14. Sort students by marks in descending order.
15. Add a `Passed` column.
16. Create a `Grade` column using `apply()`.
17. Find duplicate rows.
18. Remove duplicate rows.
19. Find missing values.
20. Fill missing numerical values with the median.

---

## 🟠 GroupBy Practice

21. Find average marks by department.
22. Find maximum salary by department.
23. Count employees in each department.
24. Find average salary by department and gender.
25. Find minimum and maximum marks by department.

---

## 🔵 Merge Practice

26. Create a student DataFrame.
27. Create a marks DataFrame.
28. Merge them using `StudentID`.
29. Try an inner join.
30. Try a left join.
31. Try an outer join.

---

## 🔴 Real-World Practice

32. Load a CSV dataset.
33. Inspect its structure.
34. Find missing values.
35. Find duplicates.
36. Clean column names.
37. Convert incorrect data types.
38. Clean string columns.
39. Analyze numerical columns.
40. Group data by a categorical column.
41. Find the top 10 records.
42. Create a pivot table.
43. Save the cleaned dataset.

---

# 38. Final Mental Model

Think of **Pandas as a tool for working with tables in Python.**

```text
                         PANDAS
                           │
              ┌────────────┴────────────┐
              │                         │
           Series                   DataFrame
              │                         │
        One Column                 Full Table
                                        │
                 ┌──────────────────────┼──────────────────────┐
                 │                      │                      │
              Select                  Clean                Transform
                 │                      │                      │
             loc / iloc            Missing Values         apply()
             Filtering             Duplicates             map()
                 │                 Data Types             sort()
                 │                      │                      │
                 └──────────────────────┼──────────────────────┘
                                        │
                                     Analyze
                                        │
                       ┌────────────────┼────────────────┐
                       │                │                │
                    groupby          Statistics       Pivot
                       │                │                │
                       └────────────────┼────────────────┘
                                        │
                                     Combine
                                        │
                              merge / join / concat
```

---

# ⭐ The 10 Pandas Functions You Should Master First

If you are a beginner, focus on these first:

```python
pd.read_csv()

df.head()

df.info()

df.describe()

df["column"]

df.loc[]

df.iloc[]

df.isna()

df.fillna()

df.groupby()
```

After mastering those, learn:

```python
df.drop_duplicates()

df.sort_values()

df.value_counts()

df.apply()

pd.merge()

pd.concat()

pd.pivot_table()
```

---

# 🧠 Pandas in Data Science

A typical Data Science workflow looks like this:

```text
Raw Dataset
     ↓
   Pandas
     ↓
Load Data
     ↓
Explore Data
     ↓
Clean Data
     ↓
Transform Data
     ↓
Analyze Data
     ↓
Visualize Data
     ↓
Machine Learning
```

Pandas is important because it acts as the bridge between **raw data** and later stages such as:

```text
Data Analysis
     ↓
Data Visualization
     ↓
Feature Engineering
     ↓
Machine Learning
```

---

# 🚀 Quick Rule for Any New Dataset

Whenever you receive a new dataset, start with:

```python
import pandas as pd

df = pd.read_csv("data.csv")

df.head()

df.shape

df.info()

df.describe()

df.isna().sum()

df.duplicated().sum()
```

Then ask:

```text
Is data missing?
        ↓
fillna() / dropna()

Are there duplicates?
        ↓
drop_duplicates()

Are data types wrong?
        ↓
astype() / to_numeric() / to_datetime()

Is text dirty?
        ↓
.str methods

Need filtering?
        ↓
Boolean filtering / query()

Need summary?
        ↓
groupby() / agg()

Need to combine datasets?
        ↓
merge() / join() / concat()

Need to reshape?
        ↓
pivot() / melt()
```

---

# 🎯 Final Summary

Pandas mainly helps you do **5 things**:

```text
1. LOAD
   ↓
   Read data from CSV, Excel, JSON, SQL, etc.

2. EXPLORE
   ↓
   Understand rows, columns, types and statistics.

3. CLEAN
   ↓
   Handle missing values, duplicates and incorrect data.

4. TRANSFORM
   ↓
   Filter, sort, modify, group and reshape data.

5. ANALYZE
   ↓
   Calculate statistics and extract useful information.
```

### Remember:

```text
Series    → One-dimensional data
DataFrame → Two-dimensional table

loc       → Label-based selection
iloc      → Position-based selection

isna()    → Find missing values
fillna()  → Fill missing values
dropna()  → Remove missing values

groupby() → Group and analyze
merge()   → Join related datasets
concat()  → Combine datasets
pivot()   → Reshape data
melt()    → Wide → Long

apply()   → Apply custom function
map()     → Map values
```

> **Don't memorize Pandas. Practice it.**
>
> The goal is not to remember 100+ functions. The goal is to look at a dataset and know **which Pandas operation can solve the proble**


Pandas Complete Notes

Part of: ds-learnings
Topic: Pandas
Level: Beginner → Intermediate → Practical Data Analysis
Goal: Learn Pandas from the basics to the operations most commonly used in Data Science, Data Analysis, ML preprocessing, and real-world datasets.

Table of Contents

What is Pandas?

Why is Pandas Required?

Installation and Import

Core Pandas Objects

Series

DataFrame

Creating DataFrames

Reading and Writing Data

Inspecting Data

Selecting Data

Filtering Data

Adding, Updating, and Deleting Data

Sorting Data

Missing Data

Duplicates

Data Types

String Operations

Date and Time

Apply, Map, and Transform

GroupBy

Aggregation

Merge, Join, and Concatenate

Reshaping Data

Pivot Tables

Value Counts and Cross Tables

Statistical Operations

Correlation and Covariance

Reading Large Datasets

Useful Parameters

Common Data Cleaning Workflow

Mini Practical Project

Common Errors

Pandas Cheat Sheet

Learning Order

Practice Questions

1. What is Pandas?

Pandas is a Python library used for:

Data manipulation

Data cleaning

Data analysis

Data transformation

Data exploration

Handling structured/tabular data

The name comes from Panel Data.

Pandas is built mainly around two objects:

Series → one-dimensional data

DataFrame → two-dimensional tabular data

Simple Example

Imagine this table:

Name

Age

Marks

Rahul

20

85

Priya

21

92

Aman

19

78

In Pandas, this table can be represented as a DataFrame.

import pandas as pd

data = {
    "Name": ["Rahul", "Priya", "Aman"],
    "Age": [20, 21, 19],
    "Marks": [85, 92, 78]
}

df = pd.DataFrame(data)

print(df)

2. Why is Pandas Required?

Raw data is rarely perfect.

A real dataset may contain:

Missing values

Duplicate rows

Incorrect data types

Unnecessary columns

Wrong values

Different formats

Thousands or millions of rows

Pandas gives us tools to handle these problems quickly.

Example

Without Pandas:

# Manually process thousands of records

With Pandas:

df.dropna()
df.drop_duplicates()
df.sort_values("Marks")
df.groupby("Department")["Salary"].mean()

Pandas is especially useful for:

Task

Pandas Feature

Read CSV

pd.read_csv()

Read Excel

pd.read_excel()

Select columns

df[["Name", "Age"]]

Filter rows

Boolean indexing

Missing values

isna(), fillna(), dropna()

Duplicate data

duplicated(), drop_duplicates()

Sort

sort_values()

Group data

groupby()

Combine datasets

merge(), concat()

Statistics

mean(), median(), std()

Reshape

pivot(), melt()

3. Installation and Import

Install

pip install pandas

Import

import pandas as pd

pd is the conventional alias.

Check version:

print(pd.__version__)

4. Core Pandas Objects

4.1 Series

A Series is a one-dimensional labeled array.

Index    Value
0        10
1        20
2        30

Example:

import pandas as pd

marks = pd.Series([85, 90, 78])

print(marks)

4.2 DataFrame

A DataFrame is a two-dimensional labeled table.

    Name  Age  Marks
0     Rahul   20     85
1     Priya   21     90
2      Aman   19     78

Example:

df = pd.DataFrame({
    "Name": ["Rahul", "Priya", "Aman"],
    "Age": [20, 21, 19],
    "Marks": [85, 90, 78]
})

Easy way to remember

Series   = One column
DataFrame = Complete table

5. Series

5.1 Create Series

s = pd.Series([10, 20, 30, 40])

Custom index:

s = pd.Series(
    [85, 90, 78],
    index=["Rahul", "Priya", "Aman"]
)

5.2 Series from Dictionary

marks = {
    "Rahul": 85,
    "Priya": 90,
    "Aman": 78
}

s = pd.Series(marks)

5.3 Series Properties

s.index
s.values
s.dtype
s.shape
s.size
s.name

5.4 Common Series Functions

s.head()
s.tail()
s.sum()
s.mean()
s.median()
s.min()
s.max()
s.std()
s.var()
s.count()
s.nunique()
s.unique()
s.value_counts()

6. DataFrame

A DataFrame consists of:

Rows

Columns

Index

Values

Data types

Example:

df = pd.DataFrame({
    "Name": ["Rahul", "Priya", "Aman"],
    "Age": [20, 21, 19],
    "Marks": [85, 90, 78]
})

6.1 DataFrame Properties

df.shape
df.columns
df.index
df.dtypes
df.values
df.size

Important difference

df.shape

returns:

(rows, columns)

Example:

(3, 3)

7. Creating DataFrames

From Dictionary

df = pd.DataFrame({
    "Name": ["A", "B", "C"],
    "Age": [20, 21, 22]
})

From List of Lists

data = [
    ["Rahul", 20, 85],
    ["Priya", 21, 90],
    ["Aman", 19, 78]
]

df = pd.DataFrame(
    data,
    columns=["Name", "Age", "Marks"]
)

From NumPy Array

import numpy as np

arr = np.array([
    [1, 2],
    [3, 4]
])

df = pd.DataFrame(arr, columns=["A", "B"])

Empty DataFrame

df = pd.DataFrame()

8. Reading and Writing Data

Pandas is heavily used because it can work with many file formats.

8.1 CSV

Read:

df = pd.read_csv("data.csv")

Write:

df.to_csv("output.csv", index=False)

8.2 Excel

Read:

df = pd.read_excel("data.xlsx")

Write:

df.to_excel("output.xlsx", index=False)

8.3 JSON

Read:

df = pd.read_json("data.json")

Write:

df.to_json("output.json")

8.4 SQL

Conceptually:

df = pd.read_sql(query, connection)

Common File Functions

pd.read_csv()
pd.read_excel()
pd.read_json()
pd.read_sql()
pd.read_html()

9. Inspecting Data

After loading a dataset, do not immediately start modifying it.

First inspect it.

9.1 First Rows

df.head()

Default:

first 5 rows

Custom:

df.head(10)

9.2 Last Rows

df.tail()
df.tail(10)

9.3 Dataset Shape

df.shape

Example:

(1000, 8)

Meaning:

1000 rows
8 columns

9.4 Column Names

df.columns

9.5 Data Types

df.dtypes

9.6 Detailed Information

df.info()

Very important for data analysis.

It tells you:

Number of rows

Columns

Non-null values

Data types

Memory usage

9.7 Statistical Summary

df.describe()

For numerical columns:

count
mean
std
min
25%
50%
75%
max

For all columns:

df.describe(include="all")

9.8 Check Missing Values

df.isna()

Count missing values:

df.isna().sum()

Alternative:

df.isnull().sum()

10. Selecting Data

This is one of the most important Pandas topics.

10.1 Select One Column

df["Name"]

Returns a Series.

10.2 Select Multiple Columns

df[["Name", "Marks"]]

Returns a DataFrame.

Remember

df["Name"]            # Series
df[["Name"]]          # DataFrame

10.3 Select Rows Using loc

loc is label-based selection.

df.loc[0]

Rows 0 through 2:

df.loc[0:2]

Specific rows and columns:

df.loc[0:2, ["Name", "Marks"]]

10.4 Select Rows Using iloc

iloc is position-based selection.

df.iloc[0]

First 3 rows:

df.iloc[0:3]

First 2 rows and first 2 columns:

df.iloc[0:2, 0:2]

loc vs iloc

loc  → labels
iloc → integer positions

Example:

df.loc[5]

means index label 5.

df.iloc[5]

means the sixth row by position.

11. Filtering Data

Filtering means selecting rows based on conditions.

Suppose:

df = pd.DataFrame({
    "Name": ["A", "B", "C", "D"],
    "Age": [18, 22, 20, 25],
    "Marks": [75, 92, 65, 88]
})

11.1 Marks Greater Than 80

df[df["Marks"] > 80]

11.2 Age Less Than 21

df[df["Age"] < 21]

11.3 Multiple Conditions

AND:

df[(df["Age"] > 18) & (df["Marks"] > 80)]

OR:

df[(df["Age"] > 22) | (df["Marks"] > 90)]

NOT:

df[~(df["Age"] > 20)]

Important

Use:

&
|
~

instead of:

and
or
not

for Pandas Series conditions.

11.4 isin()

df[df["Name"].isin(["A", "C"])]

11.5 between()

df[df["Age"].between(18, 21)]

11.6 query()

df.query("Age > 20")

Multiple conditions:

df.query("Age > 20 and Marks > 80")

12. Adding, Updating, and Deleting Data

12.1 Add Column

df["Passed"] = df["Marks"] >= 40

12.2 Add Calculated Column

df["Bonus"] = df["Marks"] + 5

12.3 Update Column

df["Marks"] = df["Marks"] + 5

12.4 Update Specific Value

Using loc:

df.loc[0, "Marks"] = 95

Using at:

df.at[0, "Marks"] = 95

12.5 Delete Column

df.drop("Age", axis=1)

To modify the original DataFrame:

df.drop("Age", axis=1, inplace=True)

Better modern style:

df = df.drop("Age", axis=1)

12.6 Delete Row

df.drop(0)

Multiple rows:

df.drop([0, 2])

12.7 Rename Columns

df.rename(
    columns={"Marks": "Score"},
    inplace=True
)

Rename all:

df.columns = ["Name", "Age", "Score"]

13. Sorting Data

Sort Ascending

df.sort_values("Marks")

Sort Descending

df.sort_values("Marks", ascending=False)

Sort by Multiple Columns

df.sort_values(
    ["Age", "Marks"],
    ascending=[True, False]
)

Sort Index

df.sort_index()

14. Missing Data

Missing values are extremely common.

Example:

Name    Age    Marks
A       20     85
B       NaN    90
C       19     NaN

14.1 Detect Missing Values

df.isna()

Count:

df.isna().sum()

14.2 Drop Missing Rows

df.dropna()

Drop rows where all values are missing:

df.dropna(how="all")

14.3 Fill Missing Values

Fill with zero:

df.fillna(0)

Fill with mean:

df["Age"] = df["Age"].fillna(df["Age"].mean())

Fill with median:

df["Marks"] = df["Marks"].fillna(df["Marks"].median())

Fill with mode:

df["Name"] = df["Name"].fillna(df["Name"].mode()[0])

14.4 Forward Fill

df.ffill()

14.5 Backward Fill

df.bfill()

Choosing a Missing Value Strategy

Numerical data:
    mean / median

Categorical data:
    mode

Time-series data:
    forward fill / backward fill

Rows with unusable missing data:
    dropna()

15. Duplicates

Check Duplicate Rows

df.duplicated()

Count:

df.duplicated().sum()

Remove Duplicates

df.drop_duplicates()

Based on a specific column:

df.drop_duplicates(subset=["Email"])

Keep last occurrence:

df.drop_duplicates(
    subset=["Email"],
    keep="last"
)

16. Data Types

Common Pandas data types:

int64
float64
object
string
bool
datetime64
category

Check:

df.dtypes

Convert Data Type

df["Age"] = df["Age"].astype(int)

String:

df["Name"] = df["Name"].astype("string")

Category:

df["Department"] = df["Department"].astype("category")

Numeric Conversion

Useful when dirty data exists:

df["Salary"] = pd.to_numeric(
    df["Salary"],
    errors="coerce"
)

errors="coerce" converts invalid values to NaN.

17. String Operations

Pandas provides the .str accessor.

Example:

df["Name"].str.upper()

Common String Functions

.str.lower()
.str.upper()
.str.title()
.str.capitalize()
.str.strip()
.str.len()
.str.contains()
.str.startswith()
.str.endswith()
.str.replace()
.str.split()
.str.extract()

Examples

Lowercase:

df["Name"] = df["Name"].str.lower()

Remove spaces:

df["Name"] = df["Name"].str.strip()

Contains:

df[df["Name"].str.contains("rahul", case=False, na=False)]

Replace:

df["City"] = df["City"].str.replace(
    "BBSR",
    "Bhubaneswar",
    regex=False
)

Split:

df["FullName"].str.split(" ")

18. Date and Time

Pandas has strong datetime support.

Convert to Datetime

df["Date"] = pd.to_datetime(df["Date"])

Extract Date Parts

df["Year"] = df["Date"].dt.year
df["Month"] = df["Date"].dt.month
df["Day"] = df["Date"].dt.day
df["DayName"] = df["Date"].dt.day_name()

Other useful properties:

.dt.hour
.dt.minute
.dt.second
.dt.dayofweek
.dt.quarter

Filter by Date

df[df["Date"] >= "2026-01-01"]

Date Difference

df["Days"] = (
    df["EndDate"] - df["StartDate"]
).dt.days

19. Apply, Map, and Transform

These are useful for custom operations.

19.1 map()

Usually used with a Series.

df["Gender"] = df["Gender"].map({
    "M": "Male",
    "F": "Female"
})

19.2 apply()

Apply a function.

df["Marks"] = df["Marks"].apply(lambda x: x + 5)

Custom function:

def grade(mark):
    if mark >= 90:
        return "A"
    elif mark >= 75:
        return "B"
    else:
        return "C"

df["Grade"] = df["Marks"].apply(grade)

19.3 apply() on Rows

df.apply(
    lambda row: row["Marks"] + row["Bonus"],
    axis=1
)

axis=1 means row-wise.

19.4 transform()

Useful when you want output aligned with the original DataFrame.

df["DeptMean"] = (
    df.groupby("Department")["Salary"]
      .transform("mean")
)

20. GroupBy

groupby() is one of the most important Pandas concepts.

It follows:

Split → Apply → Combine

Example:

df.groupby("Department")["Salary"].mean()

Meaning:

Split data by Department

Calculate salary mean for each group

Combine results

Common GroupBy Operations

df.groupby("Department")["Salary"].sum()
df.groupby("Department")["Salary"].mean()
df.groupby("Department")["Salary"].min()
df.groupby("Department")["Salary"].max()
df.groupby("Department")["Salary"].count()

Multiple Aggregations

df.groupby("Department")["Salary"].agg(
    ["mean", "min", "max", "count"]
)

GroupBy Multiple Columns

df.groupby(
    ["Department", "Gender"]
)["Salary"].mean()

Named Aggregations

df.groupby("Department").agg(
    average_salary=("Salary", "mean"),
    maximum_salary=("Salary", "max"),
    employee_count=("Salary", "count")
)

21. Aggregation

Aggregation means reducing multiple values into summary values.

Common Aggregation Functions

sum()
mean()
median()
min()
max()
count()
std()
var()
prod()

Example:

df["Salary"].mean()

Multiple:

df["Salary"].agg(["mean", "median", "min", "max"])

22. Merge, Join, and Concatenate

These are used to combine datasets.

22.1 concat()

Used to stack DataFrames.

Vertical

result = pd.concat(
    [df1, df2],
    axis=0,
    ignore_index=True
)

Horizontal

result = pd.concat(
    [df1, df2],
    axis=1
)

22.2 merge()

Used like SQL JOIN.

Example:

students = pd.DataFrame({
    "StudentID": [1, 2, 3],
    "Name": ["A", "B", "C"]
})

marks = pd.DataFrame({
    "StudentID": [1, 2, 3],
    "Marks": [85, 90, 78]
})

result = pd.merge(
    students,
    marks,
    on="StudentID"
)

Types of Merge

pd.merge(df1, df2, how="inner")
pd.merge(df1, df2, how="left")
pd.merge(df1, df2, how="right")
pd.merge(df1, df2, how="outer")

Meaning

inner → matching records only
left  → all left + matching right
right → all right + matching left
outer → everything from both

22.3 join()

Often used for joining using indexes.

df1.join(df2)

23. Reshaping Data

Reshaping changes the structure of a DataFrame.

Important functions:

pivot()
pivot_table()
melt()
stack()
unstack()

23.1 pivot()

df.pivot(
    index="Date",
    columns="Product",
    values="Sales"
)

23.2 melt()

Converts wide data into long format.

pd.melt(
    df,
    id_vars=["Name"],
    value_vars=["Math", "Science"]
)

23.3 stack()

df.stack()

23.4 unstack()

df.unstack()

24. Pivot Tables

Pivot tables are useful for summarizing data.

pd.pivot_table(
    df,
    values="Sales",
    index="Department",
    columns="Month",
    aggfunc="sum"
)

Multiple functions:

pd.pivot_table(
    df,
    values="Sales",
    index="Department",
    aggfunc=["sum", "mean"]
)

25. Value Counts and Cross Tables

value_counts()

Used to count unique values.

df["Department"].value_counts()

Percentage:

df["Department"].value_counts(normalize=True)

nunique()

Number of unique values:

df["Department"].nunique()

unique()

Get unique values:

df["Department"].unique()

crosstab()

Creates frequency tables.

pd.crosstab(
    df["Department"],
    df["Gender"]
)

26. Statistical Operations

Pandas can perform many statistical calculations.

Mean

df["Marks"].mean()

Median

df["Marks"].median()

Mode

df["Marks"].mode()

Minimum

df["Marks"].min()

Maximum

df["Marks"].max()

Standard Deviation

df["Marks"].std()

Variance

df["Marks"].var()

Sum

df["Marks"].sum()

Count

df["Marks"].count()

Quantiles

df["Marks"].quantile(0.25)
df["Marks"].quantile(0.50)
df["Marks"].quantile(0.75)

27. Correlation and Covariance

Correlation

df["Age"].corr(df["Salary"])

Or:

df.corr(numeric_only=True)

Correlation generally ranges from:

-1 to +1

Interpretation:

+1 → strong positive relationship
 0 → little/no linear relationship
-1 → strong negative relationship

Correlation does not automatically mean causation.

Covariance

df["Age"].cov(df["Salary"])

28. Reading Large Datasets

Large files can consume a lot of memory.

Instead of:

df = pd.read_csv("large.csv")

use chunks:

for chunk in pd.read_csv(
    "large.csv",
    chunksize=10000
):
    print(chunk.shape)

This processes the file in smaller pieces.

29. Useful Parameters

read_csv()

pd.read_csv(
    "data.csv",
    sep=",",
    header=0,
    index_col=None,
    usecols=None,
    nrows=None,
    skiprows=None
)

Important Parameters

sep       → separator
header    → header row
index_col → column to use as index
usecols   → columns to load
nrows     → number of rows
skiprows  → rows to skip

Example:

df = pd.read_csv(
    "data.csv",
    usecols=["Name", "Age", "Salary"],
    nrows=100
)

30. Common Data Cleaning Workflow

This is a very important real-world workflow.

Step 1: Import

import pandas as pd

Step 2: Load

df = pd.read_csv("data.csv")

Step 3: Inspect

df.head()
df.shape
df.info()
df.describe()

Step 4: Check Missing Values

df.isna().sum()

Step 5: Check Duplicates

df.duplicated().sum()

Step 6: Fix Data Types

df["Age"] = pd.to_numeric(
    df["Age"],
    errors="coerce"
)

Step 7: Clean Strings

df["Name"] = df["Name"].str.strip()
df["Name"] = df["Name"].str.title()

Step 8: Handle Missing Values

df["Age"] = df["Age"].fillna(
    df["Age"].median()
)

Step 9: Remove Duplicates

df = df.drop_duplicates()

Step 10: Filter

df = df[df["Age"] >= 18]

Step 11: Analyze

df.groupby("Department")["Salary"].mean()

Step 12: Save

df.to_csv(
    "cleaned_data.csv",
    index=False
)

Remember this pipeline

Load
  ↓
Inspect
  ↓
Clean
  ↓
Transform
  ↓
Analyze
  ↓
Save

31. Mini Practical Project

Let's create a small student dataset.

import pandas as pd

df = pd.DataFrame({
    "Name": ["Rahul", "Priya", "Aman", "Sneha", "Rahul"],
    "Age": [20, 21, 19, None, 20],
    "Department": ["CSE", "ECE", "CSE", "CSE", "CSE"],
    "Marks": [85, 92, 78, 88, 85]
})

Step 1: Inspect

print(df.head())
print(df.info())
print(df.describe())

Step 2: Missing Values

print(df.isna().sum())

Fill Age:

df["Age"] = df["Age"].fillna(
    df["Age"].median()
)

Step 3: Remove Duplicates

df = df.drop_duplicates()

Step 4: Add Grade

def grade(mark):
    if mark >= 90:
        return "A"
    elif mark >= 80:
        return "B"
    elif mark >= 70:
        return "C"
    else:
        return "D"

df["Grade"] = df["Marks"].apply(grade)

Step 5: Find High Scorers

high_scorers = df[df["Marks"] >= 85]

Step 6: Department Average

department_avg = (
    df.groupby("Department")["Marks"]
      .mean()
)

Step 7: Sort Students

df = df.sort_values(
    "Marks",
    ascending=False
)

Step 8: Save

df.to_csv(
    "student_analysis.csv",
    index=False
)

32. Common Errors

Error 1: Using and

Wrong:

df[(df["Age"] > 18) and (df["Marks"] > 80)]

Correct:

df[(df["Age"] > 18) & (df["Marks"] > 80)]

Error 2: Forgetting Double Brackets

Wrong:

df["Name", "Marks"]

Correct:

df[["Name", "Marks"]]

Error 3: Confusing loc and iloc

loc  → label
iloc → position

Error 4: Chained Assignment

Avoid patterns like:

df[df["Age"] > 18]["Marks"] = 100

Prefer:

df.loc[df["Age"] > 18, "Marks"] = 100

Error 5: Wrong Data Type

For example:

"100"
"200"
"300"

may be strings rather than numbers.

Fix:

df["Salary"] = pd.to_numeric(
    df["Salary"],
    errors="coerce"
)

33. Pandas Cheat Sheet

Import

import pandas as pd

Create

pd.Series()
pd.DataFrame()

Read

pd.read_csv()
pd.read_excel()
pd.read_json()

Write

df.to_csv()
df.to_excel()
df.to_json()

Inspect

df.head()
df.tail()
df.info()
df.describe()
df.shape
df.columns
df.dtypes

Select

df["col"]
df[["col1", "col2"]]
df.loc[]
df.iloc[]

Filter

df[df["col"] > value]
df[df["col"].isin(values)]
df[df["col"].between(a, b)]
df.query()

Missing Data

df.isna()
df.isna().sum()
df.dropna()
df.fillna()
df.ffill()
df.bfill()

Duplicates

df.duplicated()
df.drop_duplicates()

Sort

df.sort_values()
df.sort_index()

Modify

df["new"] = ...
df.rename()
df.drop()
df.astype()

Strings

.str.lower()
.str.upper()
.str.strip()
.str.replace()
.str.contains()
.str.split()

Dates

pd.to_datetime()
.dt.year
.dt.month
.dt.day
.dt.day_name()

Grouping

df.groupby()
df.agg()
df.transform()

Combine

pd.concat()
pd.merge()
df.join()

Reshape

df.pivot()
pd.pivot_table()
pd.melt()
df.stack()
df.unstack()

Statistics

.sum()
.mean()
.median()
.mode()
.min()
.max()
.std()
.var()
.quantile()
.corr()
.cov()

Unique Values

.unique()
.nunique()
.value_counts()

34. Learning Order

Do not try to memorize every Pandas function.

Learn in this order:

Level 1 — Foundation

What is Pandas?

Series

DataFrame

Creating DataFrames

Reading CSV

head()

tail()

shape

columns

dtypes

info()

describe()

Level 2 — Selection

Selecting columns

Selecting rows

loc

iloc

Boolean filtering

isin()

between()

query()

Level 3 — Cleaning

Missing values

isna()

dropna()

fillna()

Duplicates

Data types

String cleaning

Date conversion

Level 4 — Transformation

Add columns

Update values

map()

apply()

transform()

Sorting

Level 5 — Analysis

groupby()

agg()

value_counts()

Statistics

Correlation

Pivot tables

Level 6 — Advanced

merge()

join()

concat()

pivot()

melt()

Large datasets

Performance

35. Practice Questions

Beginner

Create a Series containing 5 numbers.

Create a DataFrame with Name, Age, and Marks.

Print the first 5 rows.

Print the last 3 rows.

Find the shape of a DataFrame.

Print all column names.

Print only one column.

Print two columns.

Find the mean of Marks.

Find the maximum Marks.

Intermediate

Filter students with marks greater than 80.

Filter students between age 18 and 22.

Find students from the CSE department.

Sort students by marks descending.

Add a Passed column.

Create a Grade column using apply().

Find duplicate rows.

Remove duplicate rows.

Find missing values.

Fill missing numerical values with the median.

GroupBy Practice

Find average marks by department.

Find maximum salary by department.

Count employees in each department.

Find average salary by department and gender.

Find minimum and maximum marks by department.

Merge Practice

Create a student DataFrame.

Create a marks DataFrame.

Merge them using StudentID.

Try an inner join.

Try a left join.

Try an outer join.

Real-World Practice

Load a CSV dataset.

Inspect its structure.

Find missing values.

Find duplicates.

Clean column names.

Convert incorrect data types.

Clean string columns.

Analyze numerical columns.

Group data by a categorical column.

Find the top 10 records.

Create a pivot table.

Save the cleaned dataset.

Final Mental Model

Think of Pandas as a tool for working with tables in Python.

    PANDAS
                │
        ┌───────┴───────┐
        │               │
     Series          DataFrame
                        │
          ┌─────────────┼─────────────┐
          │             │             │
       Select         Clean        Transform
          │             │             │
      loc/iloc       NaN          apply/map
      filtering      duplicate     sort
          │             │             │
          └─────────────┼─────────────┘
                        │
                     Analyze
                        │
              ┌─────────┼─────────┐
              │         │         │
           groupby    stats     pivot
              │         │         │
              └─────────┼─────────┘
                        │
                     Combine
                        │
              merge / join / concat

The 10 Functions You Should Master First

If you are a beginner, start with these:

pd.read_csv()
df.head()
df.info()
df.describe()
df["column"]
df.loc[]
df.iloc[]
df.isna()
df.fillna()
df.groupby()

Then learn:

df.drop_duplicates()
df.sort_values()
df.value_counts()
df.apply()
pd.merge()
pd.concat()
pd.pivot_table()

Pandas in Data Science

A typical Data Science workflow looks like:

Raw Dataset
     ↓
   Pandas
     ↓
Load Data
     ↓
Explore Data
     ↓
Clean Data
     ↓
Transform Data
     ↓
Analyze Data
     ↓
Visualize Data
     ↓
Machine Learning

Pandas is therefore important because it sits between raw data and the later stages of analysis, visualization, and machine learning.

Quick Rule

When working with a new dataset, remember:

import pandas as pd

df = pd.read_csv("data.csv")

df.head()
df.shape
df.info()
df.describe()
df.isna().sum()
df.duplicated().sum()

Then decide:

Missing?     → fillna / dropna
Duplicate?   → drop_duplicates
Wrong type?  → astype / to_numeric / to_datetime
Dirty text?  → .str methods
Need filter? → boolean indexing / query
Need summary?→ groupby / agg
Need combine?→ merge / concat
Need reshape?→ pivot / melt

This is the practical founda
