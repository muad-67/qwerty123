# HTML5 Practical (No CSS, No JS)

This project demonstrates semantic HTML5 structure, accessibility features, and media embedding.  
It was built as a practical exercise in pure HTML5 (no CSS or JavaScript).

## Pages
- **index.html** — Semantic layout, skip link, headings, quotes, micro-elements.
- **about.html** — Sections, unordered/ordered/definition lists.
- **media.html** — Responsive images, audio, and video with captions.
- **extras.html** — Tables, `<details>`, `<dialog>`, `<progress>`, `<meter>`.

## Live Demo
- 🌐 **GitHub Pages:** https://username.github.io/html5-practical/

## Build and Run

Manual (from /Users/salmaan/Desktop/HTML5):

1) Build the image:
   docker build -t <yourhub>/html5-site:latest .

2) Run locally (maps host 8080 → container 80):
   docker run -d --name html5-local -p 8080:80 <yourhub>/html5-site:latest

3) Open in browser:
   http://localhost:8080/media.html

4) Stop & remove test container:
   docker rm -f html5-local

Push to Docker Hub (manual):

1) Login:
   docker login

2) Push:
   docker push <yourhub>/html5-site:latest

Quick commands (using provided scripts)

1) Make scripts executable (once):
   chmod +x build_and_push.sh run_container.sh

2) Build and push (interactive login):
   DOCKERHUB_USERNAME=myuser ./build_and_push.sh myuser/html5-site:latest

3) Build and push (non-interactive):
   export DOCKERHUB_USERNAME=myuser
   export DOCKERHUB_PASSWORD='your_secret'
   ./build_and_push.sh

4) Run using helper script:
   ./run_container.sh myuser/html5-site:latest html5-local 8080

## Troubleshooting: push access denied (insufficient_scope / authorization failed)

1) Ensure you're logged in:
   docker login
   # enter your Docker Hub username and password (or use a token)

2) Verify image is tagged with your Docker Hub username:
   # If your local image is named html5-demo, tag it:
   docker tag html5-demo:latest yourhub/html5-site:latest

3) Push the tagged image:
   docker push yourhub/html5-site:latest

4) If push still fails:
   - Check that the image name uses your username or an org you belong to (yourhub/...)
   - Create the repository on https://hub.docker.com/repository/create if required
   - Re-run 'docker login' and retry

Example full sequence:
   cd /Users/salmaan/Desktop/HTML5
   docker build -t html5-demo .
   docker tag html5-demo:latest yourhub/html5-site:latest
   docker login
   docker push yourhub/html5-site:latest
