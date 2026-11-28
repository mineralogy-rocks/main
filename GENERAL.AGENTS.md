# Project Overview

This folder is a root-level directory containing repositories for the data management, and client and backend applications and 

## Issue Tracker

We are using GitHub issues to track bugs and feature requests.

## Technology Stack

- **NGINX** - Proxy server
- **Docker & docker-compose** - Containerization
- **Next.js** - Frontend applications
- **Tailwind CSS** - CSS framework
- **Django with Django REST Framework** - Backend API
- **PostgreSQL** - Databases

## Project Structure

> **Note:** Each subfolder contains a specific `CLAUDE.md` file with detailed documentation. Please refer to those when working on specific projects.

### Core Repositories

#### `/main`
Main orchestration repository for running applications locally.

**Contains:**
- Makefile with helper commands
- Shell scripts
- NGINX configurations
- docker-compose definition

### Backend Applications

#### `/backend` ⭐ **STANDARD**
Django-based backend application.

**🐳 Docker container name:** `backend`
**Local URL:** http://api.mineralogy.rocks.local/
**Status:** Main API for a client application


### Frontend Applications

#### `/keep-rocking` ⭐ **STANDARD**
Next.js-based frontend application.

**Dependencies:**
- `/backend` (API)

**🐳 Docker container name:** `keep-rocking`
**Local URL:** http://mineralogy.rocks.local/
**Status:** Current working standard - follow this repository's structure and practices for new frontend projects

#### `/gems-labe`
Gemological services website.

**Stack:** Next.js 16, React 19, Tailwind CSS 4, Framer Motion, Three.js, Resend

**🐳 Docker container name:** `gems-labe`
**Local URL:** http://gemsla.be.local/


### Data Management Repositories

#### `/erebus` ⭐ **STANDARD**
Python-based data management application.

**Dependencies:**
- `/backend` (API)

**🐳 Docker container name:** `erebus`
**Status:** Current working standard - follow this repository's structure and practices for new data management projects


### Publications

#### `/software-design`
The book *Software Design in Geosciences*, written in Quarto (HTML, Typst PDF, EPUB).

**🐳 Docker container name:** `software-design`
**Local URL:** http://software-design.local/


## Development Patterns

### Infrastructure
- **Docker & docker-compose** for local application execution
- **NGINX** as proxy server

### Libraries Context

Always use context7 when I need code generation, setup or
configuration steps, or library/API documentation. This means
you should automatically use the Context7 MCP tools to resolve
library id and get library docs without me having to
explicitly ask.

### Version Control & CI/CD
- **GitHub** for version control
- **GitHub Actions** for CI/CD integration
- **GitLab** for Docker container storage


### Running the applications locally

The docker-compose definition for each application can be found in `/main/docker-compose.yaml`.
You should **never** run the applications directly from the repository root.

We are using the following command to start all containers:

`docker-compose up -d`

or we start only one container that also starts its dependencies:

`docker-compose up backend`

### Database queries

If asked to run the database queries, you should execute them using the database container. You can use `mr` as a database name, username and password.
**Do not execute any queries in the database that is not running on the local machine.**

Here is the example:
```
docker-compose exec db psql -U mr -d mr -c "SELECT * FROM public.rock_type;"
```

### Debugging

Always check the logs of a specific container for debugging purposes.


## Best Practices and Rules

1. **Frontend applications:** Always check the mobile view of the page for responsiveness.
2. **New frontend Projects:** Follow `/keep-rocking` repository structure and practices.
4. **Backend API:** Use `/backend` as the standard.
5. **Documentation:** Always refer to specific `CLAUDE.md` in each repository, e.g. `/{project-name}/CLAUDE.md` for detailed development instructions, API documentation, and project-specific patterns.
6. Use comments ONLY when absolutely necessary. Don't pollute code with unneded.
7. Use tabs for indentation.
8. Follow PEP-8 rules for python projects.


## Formatting rules

### Python
   - Use tabs for indentation with indent size 4.
   - Follow PEP-8 rules for python projects.
