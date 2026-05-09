# LTM Sales Analysis — Llego Tu Mate 2022

## Overview
Sales analysis of LTM, an Argentine mate products company.
1 year of transactional data (4,093 sales) across 22 provinces.

**Tools:** Excel · SQL Server · Power BI  
**Dataset:** Internal company data (anonymized)

---

## Key Findings

- **Winter peak:** June was the best month with $4M+ in sales,
  nearly double the monthly average.
- **Payment method impact:** Credit card users spend 2x more
  than cash customers ($13,536 vs $5,929 avg ticket).
- **Volume ≠ Profitability:** Chaco leads in total sales but
  Chubut has the best profit margin (49.97%).
- **Afternoon shift dominates:** 60% of transactions happen
  in the afternoon. Mates lead in revenue, Bombillas in volume.

---

## Project Structure

| File | Description |
|------|-------------|
| `dataset_ltm.xlsx` | Original dataset (7 tables) |
| `ltm_queries.sql` | SQL queries with JOINs and window functions |
| `ProyectoFinalToledoJoel.pbix` | Power BI dashboard |

---

## Dashboard Preview

![Ventas](ventas_preview.png)
![Compradores](compradores_preview.png)
![Productos](productos_preview.png)

---

## Process

**1. Data Modeling (Excel)**  
7 related tables: sales, products, payment methods, provinces,
gender, transport and shift. Star schema structure.

**2. SQL Analysis (SQL Server)**  
6 queries covering seasonal trends, payment analysis,
margin by province, top products by region using JOINs,
GROUP BY, HAVING, ROW_NUMBER() and subqueries.

**3. Dashboard (Power BI)**  
4-page interactive dashboard with filters by month and province.

---

*Project developed as part of personal Data Analytics portfolio.*
