## 2024-10-24 - Dialog Input Patterns
**Learning:** Dialogs requiring user input (like file creation) create friction when they require an extra tap to focus.
**Action:** Always use `autofocus: true`, `textInputAction: TextInputAction.done`, and `onSubmitted` handlers for single-input dialogs to support "type and enter" workflows.
