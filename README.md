## **Deploying a Static Website on a Local Kubernetes Cluster**

### **Brief Description**

This project demonstrates the fundamental skills of containerization and orchestration by deploying a static website to a local Kubernetes environment. It serves as a hands-on portfolio piece to showcase proficiency in building, managing, and exposing a cloud-native application.

----------

### **Project Overview**

This project utilizes the following key technologies to build and deploy a containerized web application to a local Kubernetes cluster:

-   **OrbStack / Docker:** Used to build the container image and manage the local container runtime.
    
-   **Minikube:** Provides a local, single-node Kubernetes cluster for development and testing.
    
-   **Kubectl:** The command-line tool used to interact with the Kubernetes cluster and manage the deployment.
    
-   **Kubernetes (Deployment & Service):** The orchestration system used to define, deploy, and expose the web application.
    

----------

### **Key Learnings and Skills**

-   **Local Environment Setup and Configuration:** Successfully installed and configured all the necessary tools (OrbStack, Minikube, and kubectl) to create a functional development environment.
    
-   **Containerization:** Demonstrated the ability to create a `Dockerfile` to build a custom container image for a web application.
    
    **Example Dockerfile:**
    
    ```
    FROM nginx:alpine
    COPY . /usr/share/nginx/html
    
    ```
    
-   **Kubernetes Fundamentals:** Applied core Kubernetes concepts to define an application using manifest files for a `Deployment` and a `Service`.
    
    **Example Manifest (`deployment.yaml`):**
    
    YAML
    
    ```
    apiVersion: apps/v1
    kind: Deployment
    metadata:
      name: my-website-deployment
    spec:
      replicas: 1
      selector:
        matchLabels:
          app: my-website
      template:
        metadata:
          labels:
            app: my-website
        spec:
          containers:
          - name: my-website-container
            image: my-website-image:latest
            imagePullPolicy: IfNotPresent
            ports:
            - containerPort: 80
    ---
    apiVersion: v1
    kind: Service
    metadata:
      name: my-website-service
    spec:
      selector:
        app: my-website
      ports:
        - protocol: TCP
          port: 80
          targetPort: 80
      type: NodePort
    
    ```
    
-   **Local Kubernetes Orchestration:** Successfully deployed a containerized application to a local cluster and exposed it for public access.
    
-   **Troubleshooting and Problem-Solving:** Debugged and resolved multiple common technical issues, such as driver conflicts, image pull errors, and service availability problems.