# How to publish this project to GitHub

Follow these steps once. Delete this file (`SETUP_GITHUB.md`) after the repo is published — it isn't part of the project.

## 1. Clean up the partial `.git` folder

A previous step left an empty `.git` folder in this directory. Delete it before continuing:

- **File Explorer:** open this folder, enable *View → Show → Hidden items*, then delete the `.git` folder.
- **Or in PowerShell** (from this folder):
  ```powershell
  Remove-Item -Recurse -Force .git
  ```

## 2. Create the empty GitHub repository

1. Go to <https://github.com/new>.
2. **Repository name:** `tennis-padel-database` (suggested — feel free to change).
3. **Description:** *Relational database in MySQL for managing tennis & padel players, courts, and matches. UFV Data Engineering final project.*
4. **Visibility:** Public.
5. **Do NOT** check *Add a README*, *Add .gitignore*, or *Choose a license* — you already have those locally.
6. Click **Create repository**.

GitHub will show a "…or push an existing repository" snippet. You'll use a similar one in the next step.

## 3. Initialize, commit, and push from this folder

Open **Git Bash** or **PowerShell** in this folder (`Final Project`) and run:

```bash
git init -b main
git config user.name "Alejandro Magdiel Muñiz Corona"
git config user.email "amagdielmc@gmail.com"
git add .
git commit -m "Initial commit: tennis & padel database project"
git remote add origin https://github.com/<YOUR-USERNAME>/tennis-padel-database.git
git push -u origin main
```

Replace `<YOUR-USERNAME>` with your actual GitHub username.

The first push will prompt for credentials. Use a **personal access token** (not your password):

- Generate one at <https://github.com/settings/tokens> → *Generate new token (classic)* → check the `repo` scope.
- Paste the token when git asks for a password.

After this completes, your project is live at `https://github.com/<YOUR-USERNAME>/tennis-padel-database`.

## 4. Polish the GitHub page (optional)

- Add **topics** on the repo page: `mysql`, `database`, `data-engineering`, `sql`, `er-diagram`, `portfolio`.
- Set the **About** description to match the one above.
- Pin the repo to your profile from your GitHub homepage.

## 5. Delete this guide

```bash
git rm SETUP_GITHUB.md
git commit -m "Remove setup guide"
git push
```
