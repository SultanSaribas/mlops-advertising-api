# 🚀 ML Model Deployment with FastAPI, Docker & Terraform

This project demonstrates an end-to-end MLOps pipeline: training a machine learning model, serving it as a REST API using FastAPI, containerizing it with Docker, and deploying the application using Terraform.

---

## 📌 Objective

- Train a regression model on the Advertising dataset.
- Serve it via a REST API with FastAPI.
- Containerize the application using Docker.
- Deploy and expose the container using Terraform.

---

## 📊 Dataset

**Advertising Dataset**  
📎 [https://raw.githubusercontent.com/erkansirin78/datasets/master/Advertising.csv](https://raw.githubusercontent.com/erkansirin78/datasets/master/Advertising.csv)

- **Features**: TV, Radio, Newspaper advertising budgets
- **Target**: Sales

---

## 🧠 Model Training

We use a `RandomForestRegressor` to learn the relationship between advertising budgets and sales. The trained model is saved as a `.pkl` file using `joblib`.

### 🔧 Train the Model

```bash
python model/train_model.py
```

This generates:
```
model/advertising_model.pkl
```

---

## 🌐 FastAPI Application

A FastAPI application is used to serve the model. It includes a POST endpoint that accepts advertising budgets and returns the predicted sales.

### Endpoint

`POST /prediction/advertising`

#### ✅ Sample Input
```json
{
  "TV": 230.1,
  "Radio": 37.8,
  "Newspaper": 69.2
}
```

#### 📤 Sample Output
```json
{
  "predicted_sales": 22.5
}
```

### Run Locally

```bash
uvicorn app.main:app --reload
```

Open Swagger UI at:  
📍 [http://localhost:8000/docs](http://localhost:8000/docs)

---

## 🐳 Docker Deployment

The FastAPI app is containerized using Docker.

### 🔨 Build the Docker Image

```bash
docker build -t advertising-prediction:1.0 .
```

### ▶️ Run the Container

```bash
docker run --rm --name ml-prediction -p 8000:8000 -d advertising-prediction:1.0
```

Access API at:  
📍 [http://localhost:8000/docs](http://localhost:8000/docs)

---

## ☁️ Terraform Automation

Terraform is used to automate the deployment process:

- Build Docker image
- Run container
- Expose container on port `8002`

### 🔧 Steps to Deploy

```bash
cd terraform
terraform init
terraform apply  # confirm with 'yes' when prompted
```

After deployment, open:  
📍 [http://localhost:8002/docs](http://localhost:8002/docs)

---

## 📂 Project Structure

```
.
├── app/
│   ├── main.py             # FastAPI application
│   └── schemas.py          # Pydantic models for input validation
├── model/
│   ├── train_model.py      # Model training script
│   └── advertising_model.pkl
├── Dockerfile              # Docker image definition
├── requirements.txt        # Python dependencies
├── terraform/
│   └── main.tf             # Terraform infrastructure config
├── .gitignore
└── README.md
```

---

## 📦 Requirements

- Python 3.8+
- Docker
- Terraform

Install Python packages:

```bash
pip install -r requirements.txt
```

---

## 🧪 Sample Test Case

Use this input in Swagger UI or Postman:

```json
{
  "TV": 44.5,
  "Radio": 39.3,
  "Newspaper": 45.1
}
```

---

## 📝 License

This project is for educational purposes as part of the MLOps Bootcamp.

---