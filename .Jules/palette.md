## 2024-10-18 - High-Velocity Data Entry UX
**Learning:** In scanning applications, users expect a keyboard-only workflow for data entry screens (Quantity/Notes) to maintain momentum.
**Action:** Always enable `autofocus: true` on the primary input field and chain `textInputAction` (Next -> Done) to the submit action.
