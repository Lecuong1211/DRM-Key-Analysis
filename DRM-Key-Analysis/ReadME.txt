# DRM Key Usage Analysis

## Overview

This project analyzes DRM key usage for copyrighted content.

The objective is to determine the number of users who accessed DRM-protected content each day.

---

## Business Problem

A DRM key is generated whenever a user accesses premium copyrighted content.

The business wants to monitor:

- Daily DRM key usage
- Number of unique users accessing DRM content
- Viewing behavior across different content providers

---

## Data Sources

### MV_PropertiesShowVN

Contains movie metadata.

| Column |
|---------|
| ID |
| Title |
| IS_DRM |

---

### Log_BHD_MovieID

Viewing logs from BHD.

---

### Log_FimPlus_MovieID

Viewing logs from Fim+.

---

### Log_DRM_List

Viewing logs from bundled content.

---

## Methodology

1. Identify DRM content using `IS_DRM = 1`.
2. Combine viewing logs.
3. Match viewing records with DRM content.
4. Count distinct users by day.

---

## SQL Techniques Used

- INNER JOIN
- UNION ALL
- CTE
- COUNT DISTINCT
- GROUP BY
- ORDER BY

---

## Output

Daily DRM key statistics.

Example:

| ViewDate | DRM_Key_Count |
|-----------|---------------|
|2025-06-01|1523|
|2025-06-02|1498|

---

## Author

Nguyen Le Cuong