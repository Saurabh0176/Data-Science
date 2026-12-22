import pickle
import warnings
from pathlib import Path

import numpy as np
from flask import Flask, jsonify, render_template_string, request

app = Flask(__name__)

# Only load pickle files you trust: unpickling can run code.
with open(Path(__file__).with_name("knn.pkl"), "rb") as f:
    model = pickle.load(f)

# (model feature, label, [(shown text, encoded value)])
# The text-to-number mapping assumes alphabetical label encoding.
# Check it against your training notebook.
FIELDS = [
    ("Education", "Education", [("Bachelors", 0), ("Masters", 1), ("PhD", 2)]),
    ("JoiningYear", "Joining year", [(str(y), y) for y in range(2012, 2019)]),
    ("City", "City", [("Bangalore", 0), ("New Delhi", 1), ("Pune", 2)]),
    ("PaymentTier", "Payment tier", [("1", 1), ("2", 2), ("3", 3)]),
    ("Age", "Age", None),
    ("Gender", "Gender", [("Female", 0), ("Male", 1)]),
    ("EverBenched", "Ever benched", [("No", 0), ("Yes", 1)]),
    ("ExperienceInCurrentDomain", "Years in current domain",
     [(str(n), n) for n in range(8)]),
]

PAGE = """<!doctype html>
<html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Employee attrition predictor</title>
<style>
:root{--bg:#eef1f6;--card:#fff;--ink:#17223b;--mute:#5b6780;--line:#d5dbe7;
--accent:#3448c5;--stay:#13806a;--leave:#c2410c}
@media(prefers-color-scheme:dark){:root{--bg:#10162a;--card:#1a2239;--ink:#edf0f7;
--mute:#a4aec6;--line:#313c5a;--accent:#7f91ff;--stay:#3cc7a8;--leave:#ff8a4c}}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--ink);
font:16px/1.5 "Segoe UI",system-ui,sans-serif}
main{max-width:920px;margin:auto;padding:32px 16px;display:grid;gap:20px;
grid-template-columns:1.5fr 1fr;align-items:start}
header{grid-column:1/-1}h1{margin:0;font-size:2rem}p{margin:4px 0;color:var(--mute)}
form,aside{background:var(--card);border:1px solid var(--line);border-radius:14px;padding:24px}
form{display:grid;grid-template-columns:1fr 1fr;gap:16px}
label{display:grid;gap:6px;font-weight:600;font-size:.9rem}
select,input,button{font:inherit;padding:10px;border-radius:8px;
border:1px solid var(--line);background:var(--card);color:var(--ink);width:100%}
button{grid-column:1/-1;background:var(--accent);border:0;color:#fff;
font-weight:700;cursor:pointer}
button:disabled{opacity:.6}
:focus-visible{outline:3px solid var(--accent);outline-offset:2px}
header{grid-row:1}form{grid-column:1;grid-row:2}
main{grid-template-rows:auto auto 1fr}
aside{grid-column:2;grid-row:2/span 2;position:sticky;top:16px;
max-height:calc(100vh - 32px);overflow-y:auto}
h2{margin:0 0 8px;font-size:1.5rem}
.wide{grid-column:1/-1;background:var(--card);border:1px solid var(--line);
border-radius:14px;padding:24px;overflow-x:auto}
#report{grid-column:1;grid-row:3;display:grid;gap:20px}#report[hidden]{display:none}
.wide{background:var(--card);border:1px solid var(--line);border-radius:14px;padding:24px}
li{margin:10px 0}
#donut{width:150px;height:150px;border-radius:50%;margin:12px auto;display:grid;
place-items:center;background:var(--line)}
#donut b{background:var(--card);width:112px;height:112px;border-radius:50%;
display:grid;place-items:center;font-size:1.8rem}
h3{margin:0 0 4px}
.row{display:grid;grid-template-columns:minmax(110px,220px) 1fr 56px;gap:10px;
align-items:center;margin:8px 0;font-size:.9rem}
.track{background:var(--line);border-radius:4px;height:14px}
.fill{display:block;height:100%;border-radius:4px;background:var(--accent)}
.fill.leave{background:var(--leave)}.fill.stay{background:var(--stay)}
table{border-collapse:collapse;width:100%;font-size:.85rem}
th,td{padding:8px;border-bottom:1px solid var(--line);text-align:left;white-space:nowrap}
td.same{font-weight:700;color:var(--accent)}
#dots{display:flex;gap:8px;margin:18px 0;flex-wrap:wrap}
.dot{width:28px;height:28px;border-radius:50%;border:2px solid var(--line);
transition:background .3s}
.dot.stay{background:var(--stay);border-color:var(--stay)}
.dot.leave{background:var(--leave);border-color:var(--leave)}
@media(max-width:700px){main{grid-template-columns:1fr;grid-template-rows:none}
form{grid-template-columns:1fr}header,form,aside,#report{grid-column:1;grid-row:auto}
aside{position:static;max-height:none}}
</style></head><body><main>
<header><h1>Employee attrition predictor</h1>
<p>Enter an employee's details to compare them with the {{k}} most similar records.</p></header>
<form id="form">
{% for name, label, options in fields %}
<label>{{label}}
{% if options %}<select name="{{name}}">
{% for text, value in options %}<option value="{{value}}">{{text}}</option>{% endfor %}
</select>{% else %}
<input type="number" name="{{name}}" min="22" max="41" value="28" required>
{% endif %}</label>
{% endfor %}
<button id="go">Predict</button>
</form>
<aside aria-live="polite">
<h2 id="title">No prediction yet</h2>
<p id="detail">Fill in the form and select Predict.</p>
<div id="donut"><b id="pct">–</b></div>
<div id="dots">{% for i in range(k) %}<span class="dot"></span>{% endfor %}</div>
<p>Each dot is one similar past employee. Orange means they left, green means they stayed.</p>
</aside>
<div id="report" hidden>
<section class="wide"><h3>What this means</h3><p id="message"></p></section>
<section class="wide"><h3>What stands out</h3><ul id="points"></ul>
<p>These compare groups in past data. They do not prove why someone leaves.</p></section>
<section class="wide"><h3>What to do next</h3><p id="advice"></p></section>
</div>
</main>
<script>
const form = document.getElementById("form");
const $ = id => document.getElementById(id);
const dots = document.querySelectorAll(".dot");
function reset(title, detail){
  $("title").textContent = title; $("detail").textContent = detail;
  dots.forEach(d => d.className = "dot");
  $("pct").textContent = "–";
  $("donut").style.background = "";
  $("report").hidden = true;
}
function report(r){
  $("pct").textContent = r.percent + "%";
  $("donut").style.background =
    `conic-gradient(var(--leave) ${r.percent}%, var(--stay) 0)`;
  $("message").textContent = r.message;
  $("advice").textContent = r.advice;
  $("points").innerHTML = r.points.map(p => `<li>${p}</li>`).join("");
  $("report").hidden = false;
}
form.addEventListener("input", () =>
  reset("No prediction yet", "Select Predict to see the result."));
form.addEventListener("submit", async e => {
  e.preventDefault();
  $("go").disabled = true;
  try{
    const res = await fetch("/predict", {method:"POST",
      headers:{"Content-Type":"application/json"},
      body:JSON.stringify(Object.fromEntries(new FormData(form)))});
    const r = await res.json();
    if(!res.ok) throw new Error(r.error);
    reset(r.prediction ? "Likely to leave" : "Likely to stay",
      `${r.left} of ${r.k} similar employees left.`);
    report(r);
    dots.forEach((d,i) => d.classList.add(i < r.left ? "leave" : "stay"));
  }catch(err){ reset("Could not predict", err.message); }
  finally{ $("go").disabled = false; }
});
</script></body></html>"""


def shown(name, value):
    """Turn an encoded number back into the text shown in the form."""
    for field, _, options in FIELDS:
        if field == name and options:
            return next((t for t, v in options if v == value), str(value))
    return str(value)


def details(values, left, k):
    """Explain the result in everyday language."""
    names = list(model.feature_names_in_)
    X = model._fit_X
    y = model.classes_[model._y]  # 1 means left
    overall = float(y.mean()) * 100

    found = []
    for name, label, _ in FIELDS:
        same = X[:, names.index(name)] == values[name]
        if same.sum() < 20:  # too few records to say anything
            continue
        rate = float(y[same].mean()) * 100
        found.append((rate - overall, label, shown(name, values[name]), rate))

    # Show the three biggest differences from the company average.
    found.sort(key=lambda item: abs(item[0]), reverse=True)
    points = [
        f"<b>{label}: {value}.</b> About {round(rate)} in 100 such employees left, "
        f"{'more' if gap > 0 else 'fewer'} than the usual {round(overall)} in 100."
        for gap, label, value, rate in found[:3] if abs(gap) >= 5
    ] or ["Nothing differs much from the average employee."]

    percent = round(left / k * 100, 1)
    if percent >= 70:
        level, advice = "high", "Talk with this employee soon about growth, pay and workload."
    elif percent >= 40:
        level, advice = "medium", "Check in regularly. The signs are mixed."
    else:
        level, advice = "low", "No special action needed. Keep up normal check-ins."
    message = (f"The risk of leaving looks {level}. We found the {k} most similar "
               f"past employees, and {left} of them left.")

    return {"percent": percent, "message": message,
            "advice": advice, "points": points}


@app.get("/")
def home():
    return render_template_string(PAGE, fields=FIELDS, k=model.n_neighbors)


@app.post("/predict")
def predict():
    data = request.get_json(silent=True) or {}
    try:
        values = {name: int(data[name]) for name, _, _ in FIELDS}
    except (KeyError, TypeError, ValueError):
        return jsonify(error="Fill in every field with a whole number."), 400

    for name, label, options in FIELDS:
        allowed = [v for _, v in options] if options else range(22, 42)
        if values[name] not in allowed:
            return jsonify(error=f"{label} is outside the supported range."), 400

    row = np.array([[values[n] for n in model.feature_names_in_]])
    with warnings.catch_warnings():
        # The model was fitted on a DataFrame; column order is matched above.
        warnings.filterwarnings("ignore", message="X does not have valid feature names")
        probs = model.predict_proba(row)[0]
        prediction = int(model.predict(row)[0])
        k = model.n_neighbors
        left = round(float(probs[1]) * k)
        extra = details(values, left, k)

    return jsonify(prediction=prediction, k=k, left=left, **extra)


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)