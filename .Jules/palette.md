## 2024-10-25 - Dialog Input UX
**Learning:** AlertDialog inputs without autofocus and onSubmitted create unnecessary friction. Users expect to type immediately and hit Enter.
**Action:** Always wrap dialog inputs in StatefulBuilder (if validation needed) and add autofocus: true, textInputAction: TextInputAction.done, and onSubmitted handler.
