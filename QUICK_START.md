# Quick Start Guide

## Prerequisites
- Python 3.13+ installed
- Node.js and npm installed
- Virtual environment activated (`.venv`)

## Setup (One-time)

1. **Install Backend Dependencies:**
   ```powershell
   .\.venv\Scripts\python.exe -m pip install -r backend/requirements.txt
   ```

2. **Install Frontend Dependencies:**
   ```powershell
   cd frontend
   npm install
   cd ..
   ```

3. **Train the Model:**
   ```powershell
   .\.venv\Scripts\python.exe model/train_model.py
   ```

## Running the Application

### Option 1: Run Services Separately

**Terminal 1 - Backend:**
```powershell
.\start_backend.ps1
```
Backend will run at: http://localhost:8000

**Terminal 2 - Frontend:**
```powershell
.\start_frontend.ps1
```
Frontend will run at: http://localhost:5173

### Option 2: Manual Start

**Backend:**
```powershell
.\.venv\Scripts\python.exe backend/app/main.py
```

**Frontend:**
```powershell
cd frontend
npm run dev
```

## Testing

### Test Backend API:
```powershell
# Health check
curl http://localhost:8000/health

# Prediction
$body = @{study_hours=8; attendance=85; assignment_score=75; past_marks=70; engagement=65} | ConvertTo-Json
curl -Method POST -Uri http://localhost:8000/predict -Body $body -ContentType "application/json"
```

### Access Frontend:
Open browser to: http://localhost:5173

## API Endpoints

- `GET /health` - Health check
- `POST /predict` - Predict student performance

### Prediction Request:
```json
{
  "study_hours": 8,
  "attendance": 85,
  "assignment_score": 75,
  "past_marks": 70,
  "engagement": 65
}
```

### Prediction Response:
```json
{
  "predicted_score": 69.49,
  "pass_fail": "Pass",
  "risk_category": "Medium"
}
```

## Project Structure

```
Hackathon/
├── backend/          # Flask API server
│   ├── app/
│   │   └── main.py   # API endpoints
│   └── requirements.txt
├── frontend/         # React + Vite app
│   └── src/
│       ├── App.tsx   # Main component
│       ├── api.ts    # API client
│       └── types.ts  # TypeScript types
├── model/            # ML training
│   ├── train_model.py
│   └── artifacts/    # Trained model files
├── dataset/          # Training data
│   └── student_performance.csv
└── docs/             # Documentation

```

