screen -R mlflow_exec
mlfow server --host 0.0.0.0 --port 8100
mlflow server --host 0.0.0.0 --port 8100
screen -list
pip install mlflow
screen -list
pip install mlflow
mlflow server --host 0.0.0.0 --port 8100
screen -R mlflow
ls
mlartifacts/
ls
mlruns/
cd mlruns/
ls
cd models/
ls
cd  ..
cd ..
cd mlartifacts/
ls
cd 209298405395327541
ls
cd models
LS
ls
cd ..
ls
mkdir fastapi
ls
cd fastapi/
ls
cd ..
ls
cd fastapi/
ls
cd fastapi/
ls
cd ..
ls
cp iris_fastapi.py model.joblib requirements.txt fastapi
ls
cd fastapi/
cd ..
mv iris_fastapi.py model.joblib requirements.txt fastapi
ls
cd fastapi/
ls
pip install -r requirements.txt 
ls
uvicorn iris_fastapi:app --reload --host 0.0.0.0 
ls
cd fastapi/
ls
uvicorn iris_fastapi:app --reload --host 0.0.0.0 
sudo usermod -oG docker $USER
sudo usermod -aG docker $USER
ls 
mkdir docker_api 
ls
cp fastapi/*.* docker_api/
cd docker_api/
ls
vim Dockerfile
docker build -t iris-api .
sudo usermod -aG docker $USER
docker build -t iris-api .
ls
vim Dockerfile
docker build -t iris-api .
docker ps
sudo usermod -aG docker $USER
docker build -t iris-api .
ls
cd docker_api/
ls
docker build -t iris_api .
docker images
docker run -d -p 8200:8200
docker run -d -p 8200:8200 iris-api
docker run -d -p 8200:8200 iris_api
cd docker_api/
ls
vim Dockerfile 
docker build -t iris_api .
docker run -d -p 8200:8200 iris_api
docker logs cd61c0cb4ab7828202d42a915081c14e6f5527a60fb0a71742afb16eeaa22d95
ls
vim requirements.txt 
docker build -t iris_api .
docker images
docker run -d -p 8200:8200 iris_api
docker logs 571ca535181e0defea39d829b320471dd4599d5dd0066d5136e4b9e6888923ef
docker ps
docker stop 
docker stop 571ca535181e0defea39d829b320471dd4599d5dd0066d5136e4b9e6888923ef
docker ps
exit
ls
cd docker_api/
ls
docker images
gcloud services enable artifactregistry.googleapis.com
gcloud artifacts repositories create my-repo --repository-format=docker --location=us-central1 --description="Docker repo for ml models"
gcloud auth configure-docker us-central1-docker.pkg.key
gcloud auth configure-docker us-central1-docker.pkg.dev
docker images
docker tag iris_api us-central1-docker.pkg.dev/alert-being-461606-i5/my-repo/iris_api:latest
docker push iris_api us-central1-docker.pkg.dev/alert-being-461606-i5/my-repo/iris_api:latest
docker push  us-central1-docker.pkg.dev/alert-being-461606-i5/my-repo/iris_api:latest
kubectl get pods
kubectl config view
gcloud container clusters get-credentials mlops-cluster --region us-central1 --project alert-being-461606-i5
gcloud components install gke-gcloud-auth-plugin
sudo apt-get install google-cloud-cli-gke-gcloud-auth-plugin
gcloud container clusters get-credentials mlops-cluster --region us-central1 --project alert-being-461606-i5
kubectl config view
kubectl get pods
curl https://34.67.186.113
curl get  https://34.67.186.113:80
kubectl get nodes
gcloud auth print-access-token
kubectl get service fastapi-service
kubectl get service iris_api
kubectl get services
kubectl get service demo-iris-workload-service
kubectl get pods
kubectl logs demo-iris-workload-66ddb66644-4cxd
kubectl get pods
kubectl logs demo-iris-workload-66ddb66644-4cxd8
kubectl patch service demo-iris-workload-service   -p '{"spec":{"ports":[{"port":80,"targetPort":8200}]}}'
screen -s oppe1
mlflow server --host 0.0.0.0 --port 8100
ls
fastapi
cd fastapi/
ls
docker images
uvicorn iris_fastap:app --reload --host 0.0.0.0
ls
uvicorn iris_fastapi:app --reload --host 0.0.0.0
ls
vim iris_fastapi.py 
uvicorn iris_fastapi:app --reload --host 0.0.0.0
ls
vim iris_fastapi.py 
uvicorn iris_fastapi:app --reload --host 0.0.0.0
docker ps
docker images
docker run -d -p 8200:8200 iris_api
ls
cd ..
ls
cd docker_api/
ls
cat requirements.txt 
cat Dockerfile 
dockerstop iris_api
docker stop iris_api
docker stop f3db42db80966034cf723472199ca46eed61bb1853826c2144f00f8e20553d65
docker images
gcloud artifacts repositories list --location=us-central1
kubectl get pods
gcloud container clusters get-credentials autopilot-cluster-1 --region us-central1 --project alert-being-461606-i5
kubectl get pods
kubectl get service
kubectl port-forward svc/deployment-1-service 8200:80
kubectl get service
ls
cd docker_api/
ls

kubectl get service
kubectl get service deployment-1-service
kubectl describe svc deployment-1-service
vim service.yaml
ls
kubectl apply -f service.yaml
kubectl describe svc deployment-1-service
kubectl get service deployment-1-service
kubectl get pods
curl  34.118.227.43
kubectl describe svc deployment-1-service
kubectl get pods --show-labels
kubectl get deployments
kubectl get pods --show-labels
vim service.yaml 
kubectl edit svc deployment-1-service
kubectl get pods --show-labels
kubectl get pods
kubectl describe svc deployment-1-service
kubectl get pods --show-labels
kubectl get endpoints deployment-1-service
kubectl get pods
kubectl get service
kubectl get service deployment-1-service 
kubectl edit service deployment-1-service 
kubectl get pods
kubectl get service deployment-1-service 
kubectl get networkpolicies
kubectl -n kube-system logs -l k8s-app=kube-proxy
kubectl get pods
kubectl get service deployment-1-service 
kubectl edit service deployment-1-service 
gcloud artifacts repositories list --location=cetntral1 
gcloud artifacts repositories list --location=us-central1
kubectl get pods
gcloud container clusters get-credentials iris-api --region us-central1 --project alert-being-461606-i5
kubectl get pods
kubectl get service
kubectl edit service deployment-1-6df5b9b9d4-4ld2c
kubectl edit service deployment-1-6df5b9b9d4-lf5x8 
kubectl edit service kubernetes
kubectl get pods
kubectl get service
gcloud container clusters get-credentials iris-api --region us-central1 --project alert-being-461606-i5
gcloud artifacts repositories list --location=US-central1
gcloud artifacts repositories list --location=us-central1
ls
ls docker_api/
ls
cd docker_api/
ls
cat Dockerfile 
ls
mkdir iris-api-logs
ls
cp /fastapi/model.joblib /iris-api-logs
cd fastapi/
ls
cd ..
cp fastapi/model.joblib iris-api-logs
cd iris-api-logs/
ls
cd iris-api-logs/
ls
kubectl apply -f deployment.yaml
gcloud container clusters get-credentials demo-log-ml-cluster --region us-central1
gcloud container clusters get-credentials demo-log-ml-cluster --region us-central1-a 
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
kubectl apply -f hpa.yaml
(base) deepak_watvisave_cumminscollege_@instance-20250601-114056:~/iris-api-logs$ 
kubectl get service demo-log-ml-service
kubectl get pods -l app=demo-log-ml-
kubectl get pods -l app=demo-log-ml-service 
kubectl describe pod  demo-log-ml-service-f5fcc7885-9vwkz
kubectl get pods --show-labels
docker images
kubectl get pods --show-labels
kubectl describe pod  demo-log-ml-service-f5fcc7885-9vwkz
ls
vim deployment.yaml 
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
kubectl apply -f hpa.yaml
kubectl get service demo-log-ml-service
kubectl get pods --show-labels
ls
vim demo_log.py 
cd iris-
cd iris-api-logs/
ls
docker build -t demo_log .
docker tag demo_log us-central1-docker.pkg.dev/ alert-being-461606-i5 /my-repo/demo_log:latest
docker tag demo_log us-central1-docker.pkg.dev/alert-being-461606-i5/my-repo/demo_log:latest
docker push us-central1-docker.pkg.dev/alert-being-461606-i5/my-repo/demo_log:latest
gcloud container clusters get-credentials demo-log-ml-cluster   --zone=us-central1-a
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
cd iris-api-logs/
ls
kubectl apply -f hpa.yaml
kubectl get service demo-log-ml-service
kubectl rollout status deployment demo-log-ml-service
kubectl describe pod  demo-log-ml-service
kubectl rollout status deployment demo-log-ml-service
kubectl get service demo-log-ml-service
