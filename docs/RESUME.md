# Resume and project interview notes

**MedFlow AI — Hospital Operations & Intelligence**  
React, Node.js, SQLite, Python, scikit-learn · AI-assisted portfolio project

Suggested truthful résumé bullets (adapt them after reviewing and understanding the implementation):
- Built a full-stack hospital operations prototype with separate administrator, doctor, and patient portals, SQLite persistence, role-scoped APIs, and conflict-aware appointment scheduling.
- Implemented an explainable logistic regression pipeline trained on 3,200 synthetic scheduling outcomes; evaluated 800 held-out records and displayed accuracy, precision, recall, ROC AUC and confusion matrix.
- Developed a management analytics dashboard with 7-day workload forecasts, appointment no-show probability and CSV reporting; validated functional workflows with 41 automated tests.

**Do not claim** that the model predicts real patients accurately, production healthcare compliance, real clinical diagnostic capability, or real-world cost savings. Explain that the project was AI-assisted and you understand, tested and configured it.

## Viva preparation

1. **Why replace XAMPP?** The old PHP/MySQL local stack required Apache/MySQL services. The new Node.js REST API uses SQLite as a lightweight persistent relational database and React for the user interface. This removes the separate XAMPP dependency while preserving core workflows.
2. **How do the three logins differ?** Passwords are salted and hashed; the server stores hashed session tokens and checks roles on API requests. An admin can manage all demo records, doctors can see assigned or consulted patients, and patients only see their own records.
3. **How are double bookings prevented?** A unique partial database index rejects active appointments with the same doctor/date/time and also the same patient/date/time.
4. **Why logistic regression?** It outputs interpretable probabilities for a binary target: attended versus missed. Each feature coefficient contributes to the log-odds. The data is deliberately synthetic, making this a demonstration, not clinical evidence.
5. **How is the ML model evaluated?** Train with 2,400 examples, test on 800 unseen synthetic examples. Report accuracy, precision, recall, ROC AUC and confusion matrix. Test metrics must be interpreted with the synthetic-data limitation.
6. **How does the workload forecast work?** It averages recorded counts for matching weekdays over recent history and reports past 7-day mean absolute error for the baseline.
7. **What would you improve for production?** Secure deployment and identity provisioning, backups, formal security and privacy assessment, independent model validation/fairness checks, and hospital-specific operational workflows.
