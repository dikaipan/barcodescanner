## 2024-10-25 - Auto-Select Default Values
**Learning:** Pre-filled forms (like "Quantity: 1") often require the user to delete the default value before typing. Auto-selecting the text on focus removes this friction.
**Action:** For inputs with default values, always attach a FocusNode listener that selects all text when focused.
