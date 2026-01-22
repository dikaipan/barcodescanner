## 2024-10-27 - Dialog Input UX
**Learning:** Users expect keyboard actions (Enter/Done) to submit dialogs, and visual feedback (disabled buttons) prevents errors.
**Action:** Always wrap dialog inputs in `StatefulBuilder` or `ValueListenableBuilder` for validation state, and add `autofocus` + `onSubmitted`.
