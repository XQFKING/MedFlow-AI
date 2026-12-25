"""Reproducible educational model. All data are generated, never patient records."""
import json
from pathlib import Path
import numpy as np
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import train_test_split
from sklearn.metrics import accuracy_score, precision_score, recall_score, roc_auc_score, brier_score_loss, confusion_matrix
rng = np.random.default_rng(2026)
n = 3200
lead = rng.integers(0, 31, n)
missed = rng.integers(0, 4, n)
weekend = rng.binomial(1, .22, n)
reminder = rng.binomial(1, .65, n)
x = np.column_stack([lead/14, missed/3, weekend, reminder])
# This intentionally constructed target is not real-world or clinical evidence.
p = 1/(1+np.exp(-(-2.15+1.45*x[:,0]+1.55*x[:,1]+.36*x[:,2]-.95*x[:,3])))
y = rng.binomial(1,p)
X_train, X_test, y_train, y_test = train_test_split(x,y,test_size=.25,random_state=42,stratify=y)
model=LogisticRegression(random_state=42,max_iter=500).fit(X_train,y_train)
prob=model.predict_proba(X_test)[:,1]; pred=(prob>=.5).astype(int)
out={"name":"Synthetic appointment no-show logistic regression","version":"1.0","seed":2026,"features":["leadDays/14","priorMissed/3","weekend","reminder"],"weights":model.coef_[0].tolist(),"intercept":float(model.intercept_[0]),"metrics":{"accuracy":float(accuracy_score(y_test,pred)),"precision":float(precision_score(y_test,pred,zero_division=0)),"recall":float(recall_score(y_test,pred,zero_division=0)),"auc":float(roc_auc_score(y_test,prob)),"brier":float(brier_score_loss(y_test,prob)),"confusion":confusion_matrix(y_test,pred).tolist(),"train":len(y_train),"test":len(y_test),"threshold":.5},"disclaimer":"Generated training and test records only. This is a demonstration of operations forecasting; not clinically validated or suitable for decisions about care."}
Path(__file__).with_name('model.json').write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps(out["metrics"],indent=2))
