# Day 2 Study Notes: GitHub Actions → Docker Hub → Docker Desktop

## 1. Why Does This Workflow Exist? (The Problem It Solves)

In traditional software deployment, apps often fail with **"It works on my machine!"** because of **environment drift**:

- Different Node/Python versions on your laptop vs. a server
- Missing OS libraries or tools
- Subtle OS differences (macOS/Windows vs. Linux servers)

**Docker solves this** by packaging your app, its runtime (like Nginx or Node.js), and its dependencies into one standardized, read-only template called a **Docker Image**. Anywhere Docker runs, that image runs identically inside an isolated **Container** (much lighter and faster than a full Virtual Machine because containers share the host Linux kernel).

---

## 2. What Each Tool Does (From Code to Browser)

Think of the Day 2 pipeline as an automated assembly line:

| Stage | Tool | What it does |
| :--- | :--- | :--- |
| **1** | **Git & GitHub** | **Git** tracks changes on your computer; **GitHub** stores your source code online in a repository. |
| **2** | **Dockerfile** | A plain-text blueprint (`Dockerfile`) telling Docker *how* to package your app (e.g., `FROM nginx:alpine`, `COPY` files in, listen on port `3000`). |
| **3** | **GitHub Actions** | An automated cloud runner triggered when you `git push`. It reads `.github/workflows/docker-publish.yml`, builds your Docker image in the cloud, and logs into Docker Hub using your secret credentials. |
| **4** | **Docker Hub** | A cloud registry (like GitHub, but for built **Docker Images** instead of source code). It stores `USERNAME/repo:latest`. |
| **5** | **Docker Desktop** | Runs on your laptop. You run `docker pull` to download the image from Docker Hub and `docker run -p 3000:3000 ...` to launch a live **Container**. |
| **6** | **Browser** | You open `http://localhost:3000` and see your containerized app running. |

---

## 3. What Is the Goal of Day 2?

The goal is to build an **end-to-end CI/CD publishing loop**:

> `Existing App → GitHub → GitHub Actions → Docker Hub → Docker Desktop → Browser`

Specifically, you prove two things:

1. **Automated Build & Publish:** You don't manually build and upload Docker images from your laptop—pushing code to GitHub automatically triggers GitHub Actions to build and push the image to Docker Hub (using `DOCKERHUB_USERNAME` and `DOCKERHUB_TOKEN` stored safely in GitHub Secrets).
2. **Pull, Run, and Update Loop:** You pull that cloud-built image onto your computer with Docker Desktop, view it at `http://localhost:3000`, then edit a visible line of HTML, `git push` again, and see that **running containers don't auto-update**—you pull the new image and recreate the container to see the updated page.

---

## Key Cheat-Sheet Distinctions to Remember (For Viva / Review)

- **Image vs. Container:** An **image** is the read-only template (`docker build` / `docker pull`); a **container** is a live running instance of that image (`docker run`).
- **`RUN` vs. `CMD` (in `Dockerfile`):** `RUN` executes while *building* the image; `CMD` executes when the container *starts*.
- **`EXPOSE` vs. `-p`:** `EXPOSE 3000` only *documents* the container port; `-p 3000:3000` (in `docker run`) actually *maps* your laptop's port (`host_port:container_port`) so your browser can reach it.
- **GitHub vs. Docker Hub:** GitHub stores **source code**; Docker Hub stores **built images**.
