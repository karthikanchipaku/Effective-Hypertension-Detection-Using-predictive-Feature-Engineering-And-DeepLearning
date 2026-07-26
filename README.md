# 🩺 Effective Hypertension Detection Using Predictive Feature Engineering and Deep Learning

An advanced healthcare classification system that combines rigorous feature engineering with a hybrid Gradient Boosting and LSTM deep learning architecture to predict hypertension with high diagnostic accuracy.

---

## 🏗️ System Architecture

The project is structured around a robust clinical prediction pipeline:
* **Feature Engineering & Preprocessing** – Advanced data cleaning, feature selection, and class imbalance mitigation using SMOTE to handle skewed clinical datasets.
* **Hybrid Modeling Engine** – Integrates gradient boosting classifiers with Long Short-Term Memory (LSTM) deep learning networks to capture both tabular patterns and sequential indicators.
* **Inference Tier** – Lightweight Flask backend serving real-time predictions coupled with an interactive web user interface.

---

## 🚀 Tech Stack

* **Machine Learning & Deep Learning:** Python, PyTorch, Scikit-learn, XGBoost, LSTM, SMOTE
* **Backend & API:** Python, Flask
* **Data Processing & Analytics:** Pandas, NumPy, Matplotlib, Seaborn
* **Deployment & Version Control:** Git, GitHub, Local Web Server

---

## 📁 Repository Structure

```text
Effective-Hypertension-Detection-Using-predictive-Feature-Engineering-And-DeepLearning/
├── data/                        # Clinical datasets and preprocessing files
├── models/                      # Saved PyTorch and XGBoost model weights
├── notebooks/                   # Exploratory data analysis and model training
├── src/                         # Core pipeline modules
│   ├── preprocessing.py         # Data cleaning, SMOTE, and scaling
│   ├── feature_engineering.py   # Feature selection and transformation
│   └── train_hybrid.py          # Hybrid model training scripts
├── app.py                       # Flask backend application runner
├── templates/                   # HTML UI templates for the web interface
├── static/                      # CSS stylesheets and static assets
├── requirements.txt             # Python dependencies
├── .gitignore
└── README.md
📈 Key Features
High Diagnostic Accuracy – Achieves 94% prediction accuracy through optimized hybrid feature-model architectures.

Advanced Class Imbalance Handling – Employs SMOTE (Synthetic Minority Over-sampling Technique) to ensure reliable classification across varied patient cohorts.

Hybrid Deep Learning Framework – Combines tabular gradient boosting strengths with LSTM sequential data modeling.

Interactive Web Interface – Real-time patient metric input form via Flask to instantly compute hypertension risk assessments.
💻 Local Setup & Installation
Prerequisites
Python 3.10+

Git

1. Clone the repository
git clone [https://github.com/karthikanchipaku/Effective-Hypertension-Detection-Using-predictive-Feature-Engineering-And-DeepLearning.git](https://github.com/karthikanchipaku/Effective-Hypertension-Detection-Using-predictive-Feature-Engineering-And-DeepLearning.git)
cd Effective-Hypertension-Detection-Using-predictive-Feature-Engineering-And-DeepLearning
2. Create & activate virtual environment
python -m venv venv

# Windows
venv\Scripts\activate

# macOS / Linux
source venv/bin/activate
3. Install dependencies
pip install -r requirements.txt
4. Run the Flask Web Application
Since app.py is located in the root directory, start the application directly with:
python app.py
  Web interface will be available at: http://127.0.0.1:5000
📡 Sample Application Routes
MethodRouteDescriptionGET/Renders the primary patient health metric input UIPOST/predictProcesses clinical input features and returns hypertension risk status
🛠️ How It Works (High Level)
Data Preprocessing – Patient vital statistics and health indicators are cleaned, normalized, and balanced using SMOTE.

Feature Optimization – Key predictive indicators are engineered to maximize model sensitivity and specificity.

Hybrid Classification – Features are passed through the combined XGBoost and LSTM pipeline for final binary classification.

Web Delivery – The Flask server handles incoming requests from the frontend interface and displays immediate diagnostic probability outputs.
📄 License
This project is open source and available under the MIT License.
