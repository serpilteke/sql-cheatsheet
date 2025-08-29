# sql-cheatsheet
# 🧰 SQL Cheatsheet
Günlük işlerde sık kullanılan küçük ama hayat kurtaran SQL snippet’leri.  
Odak: **SQL Server** (ileride PostgreSQL/MySQL de eklenebilir).

## 🎯 Amaç
- Kısa, anlaşılır, “kopyala-çalıştır” notlar
- Aynı ihtiyacı tekrar aratmadan hızlı çözüm

## 📚 İçindekiler
### SQL Server
1. [Tablodaki kolon adlarını listeleme](sql-server/01-list-table-columns.sql)

---

## 🔎 1) Tablodaki kolon adlarını listeleme
```sql
-- INFORMATION_SCHEMA.COLUMNS
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'TabloAdin';

