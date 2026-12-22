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
aside{position:sticky;top:16px}h2{margin:0 0 8px;font-size:1.5rem}
#dots{display:flex;gap:8px;margin:18px 0;flex-wrap:wrap}
.dot{width:28px;height:28px;border-radius:50%;border:2px solid var(--line);
transition:background .3s}
.dot.stay{background:var(--stay);border-color:var(--stay)}
.dot.leave{background:var(--leave);border-color:var(--leave)}
@media(max-width:700px){main,form{grid-template-columns:1fr}aside{position:static}}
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
<div id="dots">{% for i in range(k) %}<span class="dot"></span>{% endfor %}</div>
<p>Each dot is one similar employee. Orange left, green stayed.</p>
</aside>
</main>
<script>
const form = document.getElementById("form");
const $ = id => document.getElementById(id);
const dots = document.querySelectorAll(".dot");
function reset(title, detail){
  $("title").textContent = title; $("detail").textContent = detail;
  dots.forEach(d => d.className = "dot");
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
    dots.forEach((d,i) => d.classList.add(i < r.left ? "leave" : "stay"));
  }catch(err){ reset("Could not predict", err.message); }
  finally{ $("go").disabled = false; }
});
</script></body></html>"""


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
    return jsonify(prediction=prediction, k=k, left=round(float(probs[1]) * k))


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)