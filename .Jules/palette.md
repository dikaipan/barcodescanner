## 2026-02-02 - Select All on Focus Pattern
**Learning:** Flutter's `TextFormField` does not select text on focus by default, forcing users to manually delete pre-filled values (like "1" for quantity).
**Action:** Use a `FocusNode` listener to set `controller.selection` to cover the entire text range when `hasFocus` is true. This significantly speeds up data entry for fields with default values.
