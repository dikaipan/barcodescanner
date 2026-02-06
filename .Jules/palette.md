## 2024-10-24 - Streamlined Data Entry Pattern
**Learning:** Users scanning multiple items need to rapidly update quantities without manual selection. Pre-filled inputs (like "1") impede this flow if not selected on focus.
**Action:** Always implement "Autofocus + Select All" for primary numeric inputs in data entry forms, and chain fields with `textInputAction: Next/Done`.
