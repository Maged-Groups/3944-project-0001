# MySQL Data Types – Complete Reference

> Reference version: MySQL 8.4  
> Storage sizes are measured in Bytes unless otherwise mentioned.

## 1. Numeric Data Types

Numeric data types are used to store numbers, including integers, decimal values, and approximate floating-point values.

### 1.1 Integer Types

Integer types store whole numbers without decimal points.

| Data Type | Signed Range | Unsigned Range | Storage |
|---|---:|---:|---:|
| `TINYINT` | -128 to 127 | 0 to 255 | 1 Byte |
| `SMALLINT` | -32,768 to 32,767 | 0 to 65,535 | 2 Bytes |
| `MEDIUMINT` | -8,388,608 to 8,388,607 | 0 to 16,777,215 | 3 Bytes |
| `INT` / `INTEGER` | -2,147,483,648 to 2,147,483,647 | 0 to 4,294,967,295 | 4 Bytes |
| `BIGINT` | -2⁶³ to 2⁶³-1 | 0 to 2⁶⁴-1 | 8 Bytes |

**Examples:**

| Data Type | Example | Common Usage |
|---|---|---|
| `TINYINT` | `25` | Small counters, status codes |
| `SMALLINT` | `15000` | Age-related counters, quantities |
| `MEDIUMINT` | `500000` | Medium-sized numeric values |
| `INT` | `1000000` | IDs, quantities, counts |
| `BIGINT` | `9000000000` | Large IDs, huge counters |

**Important Notes:**
- `INT` and `INTEGER` are exactly the same.
- `UNSIGNED` removes negative values and increases the positive range.
- `BOOL` and `BOOLEAN` are aliases for `TINYINT(1)`.
- `ZEROFILL` automatically implies `UNSIGNED` and is deprecated.
- Integer display width, such as `INT(11)`, does not change the storage size or numeric range and is deprecated.

### 1.2 Fixed-Point Types

These types store exact decimal values and are recommended for financial calculations.

| Data Type | Accepted Values | Storage |
|---|---|---|
| `DECIMAL(M,D)` | Exact decimal numbers | Variable |
| `NUMERIC(M,D)` | Same as DECIMAL | Variable |

**M = Maximum total number of digits.**

**D = Number of digits after the decimal point.**

- Maximum precision (`M`): 65 digits.
- Maximum scale (`D`): 30 digits.
- The default values are `M=10` and `D=0` when omitted.

**Examples:**

| Definition | Example Value |
|---|---|
| `DECIMAL(5,2)` | `123.45` |
| `DECIMAL(8,2)` | `123456.78` |
| `DECIMAL(10,4)` | `123456.7890` |
| `DECIMAL(5,0)` | `12345` |

**Storage Calculation:**

MySQL packs every 9 decimal digits into 4 Bytes. Remaining digits use the following storage:

| Remaining Digits | Storage |
|---|---:|
| 1–2 | 1 Byte |
| 3–4 | 2 Bytes |
| 5–6 | 3 Bytes |
| 7–8 | 4 Bytes |

The integer and fractional parts are calculated separately.

**Important Notes:**
- `DECIMAL` and `NUMERIC` are equivalent.
- Use `DECIMAL` for prices, salaries, taxes, and financial values.
- Unlike FLOAT and DOUBLE, DECIMAL stores exact decimal values.

### 1.3 Floating-Point Types

These types store approximate decimal values and are suitable for scientific and mathematical calculations where small precision differences are acceptable.

| Data Type | Precision | Storage |
|---|---|---:|
| `FLOAT` | Approximately 7 decimal digits | 4 Bytes |
| `FLOAT(p)` | Depends on p | 4 or 8 Bytes |
| `DOUBLE` | Approximately 15–16 decimal digits | 8 Bytes |
| `DOUBLE PRECISION` | Same as DOUBLE | 8 Bytes |
| `REAL` | Same as DOUBLE by default | 8 Bytes |

**FLOAT(p) Storage:**

| Precision (p) | Storage |
|---|---:|
| 0–24 | 4 Bytes |
| 25–53 | 8 Bytes |

**Examples:**

| Data Type | Example |
|---|---|
| `FLOAT` | `12.75` |
| `FLOAT` | `3.14159` |
| `DOUBLE` | `123456789.123456` |

**Important Notes:**
- FLOAT and DOUBLE store approximate values.
- DOUBLE provides more precision than FLOAT.
- `REAL` is an alias for DOUBLE by default. If `REAL_AS_FLOAT` SQL mode is enabled, it becomes an alias for FLOAT.
- Avoid FLOAT and DOUBLE for financial calculations.

### 1.4 BIT Type

Stores bit values (0 and 1).

| Data Type | Accepted Values | Storage |
|---|---|---|
| `BIT(M)` | Binary values containing 1 to 64 bits | Approximately M / 8 Bytes, rounded up |

**Examples:**

| Definition | Storage |
|---|---:|
| `BIT(1)` | 1 Byte |
| `BIT(8)` | 1 Byte |
| `BIT(16)` | 2 Bytes |
| `BIT(32)` | 4 Bytes |
| `BIT(64)` | 8 Bytes |

**Common Usage:** Flags and compact binary values.

---

## 2. Date and Time Data Types

These types store dates, times, or both.

| Data Type | Accepted Values | Storage |
|---|---|---:|
| `DATE` | `1000-01-01` to `9999-12-31` | 3 Bytes |
| `TIME` | `-838:59:59` to `838:59:59` | 3 Bytes |
| `DATETIME` | `1000-01-01 00:00:00` to `9999-12-31 23:59:59` | 5 Bytes |
| `TIMESTAMP` | `1970-01-01 00:00:01` UTC to `2038-01-19 03:14:07` UTC | 4 Bytes |
| `YEAR` | 1901 to 2155, or 0000 | 1 Byte |

### 2.1 DATE

Stores the date without time.

**Format:**
```sql
YYYY-MM-DD
```

**Example:**
```sql
'2026-12-01'
```

**Common Usage:** Birth dates, hiring dates, holidays.

### 2.2 TIME

Stores time values, including negative and large durations.

**Format:**
```sql
HH:MM:SS
```

**Examples:**
```sql
'14:30:00'
'08:15:45'
'-05:30:00'
```

**Common Usage:** Working duration, appointment time, elapsed time.

### 2.3 DATETIME

Stores both date and time.

**Format:**
```sql
YYYY-MM-DD HH:MM:SS
```

**Example:**
```sql
'2026-12-01 14:30:00'
```

**Common Usage:** Orders, appointments, registration dates.

### 2.4 TIMESTAMP

Stores a date and time value represented relative to UTC.

**Example:**
```sql
'2026-12-01 14:30:00'
```

**Common Usage:** Created timestamps, updated timestamps, event times.

**Important Notes:**
- TIMESTAMP converts values between the session time zone and UTC.
- DATETIME does not automatically perform time-zone conversion.
- TIMESTAMP has a smaller supported date range than DATETIME.

### 2.5 YEAR

Stores a year value.

**Accepted Values:**
- `1901` to `2155`
- `0000`

**Example:**
```sql
2026
```

**Common Usage:** Graduation year, manufacturing year.

### 2.6 Fractional Seconds

TIME, DATETIME, and TIMESTAMP support fractional seconds using `(fsp)`.

| Definition | Storage |
|---|---:|
| `TIME(0)` | 3 Bytes |
| `TIME(2)` | 4 Bytes |
| `TIME(4)` | 5 Bytes |
| `TIME(6)` | 6 Bytes |
| `DATETIME(0)` | 5 Bytes |
| `DATETIME(6)` | 8 Bytes |
| `TIMESTAMP(0)` | 4 Bytes |
| `TIMESTAMP(6)` | 7 Bytes |

`fsp` accepts values from 0 to 6 and specifies the number of digits after the decimal point in seconds.

Example:
```sql
'2026-12-01 14:30:45.123456'
```

---

## 3. String Data Types

String types store text and character-based values.

### 3.1 CHAR

Stores fixed-length strings.

| Data Type | Maximum Length | Storage |
|---|---:|---|
| `CHAR(M)` | 255 Characters | Depends on character set |

**Examples:**
```sql
CHAR(2)
CHAR(10)
CHAR(50)
```

If the declared length is 10 and you store `'Ali'`, MySQL pads the value with spaces to the fixed length (subject to trailing-space handling).

**Common Usage:** Country codes, fixed-length codes, gender codes.

### 3.2 VARCHAR

Stores variable-length strings.

| Data Type | Maximum Length | Storage |
|---|---:|---|
| `VARCHAR(M)` | Up to 65,535 Bytes, subject to row-size and character-set limits | Actual length + 1 or 2 Bytes |

**Examples:**
```sql
VARCHAR(50)
VARCHAR(255)
VARCHAR(1000)
```

If you define `VARCHAR(100)` and store `'Ahmed'`, MySQL stores the actual string length plus its length prefix.

**Common Usage:** Names, emails, phone numbers, addresses.

**Important Notes:**
- CHAR is fixed-length.
- VARCHAR is variable-length.
- VARCHAR uses 1 or 2 extra Bytes to store the value length.
- The maximum length is affected by the table's maximum row size and character set.

### 3.3 TEXT Types

Used for storing large amounts of text.

| Data Type | Maximum Length | Storage |
|---|---:|---|
| `TINYTEXT` | 255 Bytes | Actual length + 1 Byte |
| `TEXT` | 65,535 Bytes (64 KB - 1) | Actual length + 2 Bytes |
| `MEDIUMTEXT` | 16,777,215 Bytes (16 MB - 1) | Actual length + 3 Bytes |
| `LONGTEXT` | 4,294,967,295 Bytes (4 GB - 1) | Actual length + 4 Bytes |

**Common Usage:**
- TINYTEXT: Short descriptions.
- TEXT: Articles and descriptions.
- MEDIUMTEXT: Large content.
- LONGTEXT: Very large documents.

**Important Notes:**
- These are variable-length types.
- The limits are measured in Bytes, not necessarily characters.
- Character set encoding affects the number of characters that fit.
- The effective maximum can also depend on packet size and available resources.

---

## 4. Binary Data Types

Binary types store raw bytes rather than character-based text.

### 4.1 BINARY

Stores fixed-length binary data.

| Data Type | Maximum Length | Storage |
|---|---:|---:|
| `BINARY(M)` | 255 Bytes | M Bytes |

**Example:**
```sql
BINARY(16)
```

### 4.2 VARBINARY

Stores variable-length binary data.

| Data Type | Maximum Length | Storage |
|---|---:|---|
| `VARBINARY(M)` | Up to 65,535 Bytes, subject to row-size limits | Actual length + 1 or 2 Bytes |

**Example:**
```sql
VARBINARY(255)
```

### 4.3 BLOB Types

Used to store large binary objects such as images, files, and other binary content.

| Data Type | Maximum Length | Storage |
|---|---:|---:|
| `TINYBLOB` | 255 Bytes | Actual length + 1 Byte |
| `BLOB` | 65,535 Bytes | Actual length + 2 Bytes |
| `MEDIUMBLOB` | 16,777,215 Bytes | Actual length + 3 Bytes |
| `LONGBLOB` | 4,294,967,295 Bytes | Actual length + 4 Bytes |

**Common Usage:**
- Images
- PDF files
- Binary documents
- Other file content

**Important Notes:**
- BLOB stores binary data.
- TEXT stores character data.
- BINARY is fixed-length.
- VARBINARY is variable-length.

---

## 5. ENUM and SET Data Types

These types store values selected from a predefined list.

### 5.1 ENUM

Stores exactly one value from a predefined list.

**Syntax:**
```sql
ENUM('value1', 'value2', 'value3')
```

| Property | Description |
|---|---|
| Accepted Values | One value from the predefined list |
| Maximum Members | 65,535 |
| Storage | 1 or 2 Bytes |

**Storage:**

| Number of Values | Storage |
|---|---:|
| 1–255 | 1 Byte |
| 256–65,535 | 2 Bytes |

**Example:**
```sql
status ENUM('pending', 'approved', 'rejected')
```

Possible values:
```text
pending
approved
rejected
```

**Common Usage:** Order status, payment status, account status.

### 5.2 SET

Stores zero or more values from a predefined list.

**Syntax:**
```sql
SET('value1', 'value2', 'value3')
```

| Property | Description |
|---|---|
| Accepted Values | Zero or more predefined values |
| Maximum Members | 64 |
| Storage | 1, 2, 3, 4, or 8 Bytes |

**Storage:**

| Number of Members | Storage |
|---|---:|
| 1–8 | 1 Byte |
| 9–16 | 2 Bytes |
| 17–24 | 3 Bytes |
| 25–32 | 4 Bytes |
| 33–64 | 8 Bytes |

**Example:**
```sql
permissions SET('read', 'write', 'delete')
```

Possible stored values:
```text
read
read,write
read,delete
read,write,delete
```

**Difference Between ENUM and SET:**

| ENUM | SET |
|---|---|
| Stores one selected value | Stores multiple selected values |
| Maximum 65,535 members | Maximum 64 members |
| 1 or 2 Bytes | 1, 2, 3, 4, or 8 Bytes |

---

## 6. JSON Data Type

Stores JSON documents containing structured data.

| Data Type | Accepted Values | Storage |
|---|---|---|
| `JSON` | Valid JSON objects, arrays, strings, numbers, booleans, and null | Variable |

**Example:**
```json
{
  "name": "Ahmed",
  "age": 25,
  "active": true,
  "skills": ["PHP", "MySQL"]
}
```

**Common Usage:**
- Flexible user settings
- API responses
- Dynamic attributes
- Nested structured data

**Important Notes:**
- MySQL validates JSON documents before storing them.
- JSON is stored in an optimized binary format.
- Its storage is approximately comparable to LONGTEXT/LONGBLOB, with additional binary-format overhead.
- The maximum document size is limited by `max_allowed_packet`.

---

## 7. Spatial Data Types

Used to store geographical and geometric information.

| Data Type | Accepted Values | Storage |
|---|---|---|
| `GEOMETRY` | Any supported geometric object | Variable |
| `POINT` | A single coordinate point | Variable |
| `LINESTRING` | A sequence of points forming a line | Variable |
| `POLYGON` | A closed geometric area | Variable |
| `MULTIPOINT` | Multiple points | Variable |
| `MULTILINESTRING` | Multiple lines | Variable |
| `MULTIPOLYGON` | Multiple polygons | Variable |
| `GEOMETRYCOLLECTION` | A collection of different geometry objects | Variable |

**Examples:**

| Data Type | Example |
|---|---|
| `POINT` | A location on a map |
| `LINESTRING` | A road or route |
| `POLYGON` | A city or property boundary |
| `MULTIPOINT` | Multiple store locations |

**Common Usage:**
- Maps
- GPS applications
- Geographic information systems
- Location-based services

**Storage Notes:**
- Spatial values are stored using a 4-Byte SRID followed by their WKB representation.
- The actual size depends on the geometry and the number of coordinates.

---

## 8. Quick Comparison – All Main Data Types

| Category | Data Types |
|---|---|
| Integer | TINYINT, SMALLINT, MEDIUMINT, INT, BIGINT |
| Fixed-Point | DECIMAL, NUMERIC |
| Floating-Point | FLOAT, DOUBLE, REAL |
| Bit | BIT |
| Date | DATE |
| Time | TIME |
| Date & Time | DATETIME, TIMESTAMP |
| Year | YEAR |
| Fixed String | CHAR |
| Variable String | VARCHAR |
| Large Text | TINYTEXT, TEXT, MEDIUMTEXT, LONGTEXT |
| Fixed Binary | BINARY |
| Variable Binary | VARBINARY |
| Large Binary | TINYBLOB, BLOB, MEDIUMBLOB, LONGBLOB |
| Predefined Values | ENUM, SET |
| Structured Data | JSON |
| Spatial | GEOMETRY, POINT, LINESTRING, POLYGON, MULTIPOINT, MULTILINESTRING, MULTIPOLYGON, GEOMETRYCOLLECTION |

---

## 9. Important Notes About Storage

1. All storage sizes are expressed in Bytes.
2. Actual table storage can vary depending on the storage engine, row format, character set, indexes, and compression.
3. VARCHAR, TEXT, BLOB, JSON, and other variable-length types do not always consume their maximum declared size.
4. UTF-8 characters can occupy different numbers of Bytes:
   - ASCII characters: usually 1 Byte in UTF-8.
   - Other characters: can occupy 2, 3, or 4 Bytes.
5. `utf8mb4` supports up to 4 Bytes per character.
6. `DECIMAL` storage depends on its precision and scale.
7. TIME, DATETIME, and TIMESTAMP can require additional storage when fractional seconds are enabled.
8. The storage sizes listed here describe data-type storage, not the total size of a database table.

## 10. Choosing the Right Data Type

| Requirement | Recommended Data Type |
|---|---|
| Small whole numbers | TINYINT |
| Medium whole numbers | SMALLINT / MEDIUMINT |
| Normal IDs and counters | INT |
| Very large IDs and counters | BIGINT |
| Product prices | DECIMAL(10,2) |
| Scientific calculations | FLOAT / DOUBLE |
| Birth date | DATE |
| Appointment date and time | DATETIME |
| Automatically tracked event time | TIMESTAMP |
| Short fixed-length codes | CHAR |
| Names and emails | VARCHAR |
| Long articles and descriptions | TEXT |
| Images and binary files | BLOB |
| One value from predefined options | ENUM |
| Multiple values from predefined options | SET |
| Flexible structured information | JSON |
| Geographical coordinates | POINT |

---

## Official References

- [MySQL 8.4 – Data Types](https://dev.mysql.com/doc/refman/8.4/en/data-types.html)
- [MySQL 8.4 – Data Type Storage Requirements](https://dev.mysql.com/doc/refman/8.4/en/storage-requirements.html)
- [MySQL 8.4 – Numeric Types](https://dev.mysql.com/doc/refman/8.4/en/numeric-types.html)
- [MySQL 8.4 – Date and Time Types](https://dev.mysql.com/doc/refman/8.4/en/date-and-time-types.html)
- [MySQL 8.4 – String Types](https://dev.mysql.com/doc/refman/8.4/en/string-types.html)