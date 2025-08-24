# main.py
from fastapi import FastAPI
from pydantic import BaseModel
import joblib
import numpy as np
import pandas as pd
from typing import Optional

app = FastAPI(title="❤️ Heart Disease Prediction API")

# Load model (you'll need to train and save this first)
model = joblib.load("heart_disease_model.joblib")

# Input schema based on your dataset structure
class HeartDiseaseInput(BaseModel):
    sno: Optional[int] = None  # Optional as it's probably just an index
    age: int
    gender: str  # 'male' or 'female'
    cp: int  # chest pain type (0-3)
    trestbps: float  # resting blood pressure
    chol: float  # cholesterol
    fbs: int  # fasting blood sugar (0 or 1)
    restecg: int  # resting electrocardiographic results (0-2)
    thalach: float  # maximum heart rate achieved
    exang: int  # exercise induced angina (0 or 1)
    oldpeak: float  # ST depression induced by exercise
    slope: int  # slope of the peak exercise ST segment (0-2)
    ca: int  # number of major vessels colored by fluoroscopy (0-3)
    thal: int  # thalassemia (1-3)
    # Note: target is the output, not input

@app.get("/")
def read_root():
    return {"message": "Welcome to the Heart Disease Prediction API!"}

@app.post("/predict/")
def predict_heart_disease(data: HeartDiseaseInput):
    # Convert input to dictionary and prepare for prediction
    input_data = data.dict()
    
    # Remove sno if present as it's likely not a feature
    if 'sno' in input_data:
        del input_data['sno']
    
    # Convert gender to numerical value
    input_data['gender'] = 1 if input_data['gender'].lower() == 'male' else 0
    
    # Create DataFrame with the same feature order as during training
    feature_order = ['age', 'gender', 'cp', 'trestbps', 'chol', 'fbs', 'restecg', 
                     'thalach', 'exang', 'oldpeak', 'slope', 'ca', 'thal']
    
    input_df = pd.DataFrame([input_data])[feature_order]
    
    # Make prediction (uncomment when you have a trained model)
    # prediction = model.predict(input_df)[0]
    # prediction_proba = model.predict_proba(input_df)[0]
    
    # For now, return a mock response
    # In a real scenario, you would use:
    # return {"has_heart_disease": bool(prediction), "confidence": float(max(prediction_proba))}
    
    # Mock response for demonstration
    return {
        "has_heart_disease": True,
        "confidence": 0.87,
        "message": "This is a mock response. Train a model first for real predictions."
    }

# Additional endpoint to get feature information
@app.get("/features/")
def get_feature_info():
    return {
        "age": "Age in years",
        "gender": "Sex (male/female)",
        "cp": "Chest pain type (0-3)",
        "trestbps": "Resting blood pressure (mm Hg)",
        "chol": "Serum cholesterol (mg/dl)",
        "fbs": "Fasting blood sugar > 120 mg/dl (1 = true; 0 = false)",
        "restecg": "Resting electrocardiographic results (0-2)",
        "thalach": "Maximum heart rate achieved",
        "exang": "Exercise induced angina (1 = yes; 0 = no)",
        "oldpeak": "ST depression induced by exercise relative to rest",
        "slope": "Slope of the peak exercise ST segment (0-2)",
        "ca": "Number of major vessels colored by fluoroscopy (0-3)",
        "thal": "Thalassemia (1-3)"
    }
