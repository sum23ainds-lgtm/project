# Student Performance Predictor

Full-stack ML app that forecasts student scores using study/engagement metrics. Built with a NumPy-based linear model, Flask API, and React UI.

## Project Structure
```
/dataset     → sample CSV data
/model       → training script + artifacts
/backend     → Flask prediction API
/frontend    → React + Vite UI
/docs        → architecture & API references
/demo        → live demo steps
/agile       → planning snapshot
```

## Quickstart
```powershell
cd C:\Users\Acer\OneDrive\Desktop\Hackathon
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r backend\requirements.txt
.\.venv\Scripts\python.exe -m pip install -r model\requirements.txt
.\.venv\Scripts\python.exe model\train_model.py
```

### Run Backend
```powershell
cd backend
set FLASK_APP=app.main
..\.\venv\Scripts\python.exe -m flask run --port 8000
```

### Run Frontend
```powershell
cd frontend
npm install
npm run dev
```

Open `http://localhost:5173` and submit the form to see predicted score, pass/fail, and risk category.

## Retraining
Replace `dataset/student_performance.csv` with new data (same schema) and rerun `python model/train_model.py`. The Flask API automatically picks up the new `model/artifacts/student_performance_model.json`.

## Documentation
- `docs/architecture.md`
- `docs/api.md`
- `demo/README.md`
- `agile/plan.md`

