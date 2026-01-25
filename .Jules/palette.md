## 2024-10-25 - Keyboard Efficiency in Data Entry
**Learning:** For high-volume data entry apps (like barcode scanners), requiring users to tap "Save" or manually dismiss the keyboard breaks the workflow rhythm.
**Action:** Always implement `autofocus`, chained `textInputAction` (Next -> Done), and `onFieldSubmitted` handlers to allow a complete "Scan -> Type -> Enter" loop without touching the screen.
