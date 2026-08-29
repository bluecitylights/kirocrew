# Kiro Crew: Podman Setup & Authentication Guide

A complete, spec-driven reference guide for setting up, running, and authenticating your containerized **Kiro Crew** environment using Podman on Windows (WSL2).

---

## Prerequisites

- **Podman Desktop** installed and running on Windows with WSL2 integration enabled.
- Your project directory configured with a `docker-compose.yaml` file utilizing a named volume (`kirocrew-home`) for persistent authentication and a bind-mount for project files.

---

## Step 1: Start the Environment

Open your terminal (PowerShell or WSL) in your project directory where your `docker-compose.yaml` is located, and spin up the containers:

```powershell
podman compose up -d
```

*This command starts your containers in detached mode, using your persistent volumes and ensuring your environment state remains intact.*

---

## Step 2: Authenticate the Container

Because the Kiro CLI requires an active session inside the container, you need to log in. Run the interactive login command inside your running container (`kirocrew-kirocrew-1`):

```powershell
podman exec -it kirocrew-kirocrew-1 kiro-cli login
```

* **Device Flow / Social Login:** Follow the on-screen instructions, open the provided URL in your browser, and enter your device code to complete authentication.
* **Persistence Note:** Your login credentials and session tokens are securely stored inside your persistent named volume (`kirocrew-home`), meaning you only need to run this once.
