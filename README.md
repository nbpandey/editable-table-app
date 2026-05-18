# Editable Table App

A React app with an editable table for managing contacts with full CRUD operations and local storage persistence.

## Features

- ✅ Create new contacts
- ✅ Read/view all contacts
- ✅ Update contacts inline
- ✅ Delete contacts with confirmation
- ✅ Data persists in browser localStorage

## Setup

1. Clone the repository
2. Install dependencies:
   ```bash
   npm install
   ```

3. Run development server:
   ```bash
   npm run dev
   ```

4. Build for production:
   ```bash
   npm run build
   ```

## Deploy to GitHub Pages

1. Update `homepage` in `package.json` with your GitHub username:
   ```json
   "homepage": "https://YOUR_USERNAME.github.io/editable-table-app"
   ```

2. Install gh-pages if not already installed:
   ```bash
   npm install --save-dev gh-pages
   ```

3. Deploy:
   ```bash
   npm run deploy
   ```

4. In GitHub repository settings, set GitHub Pages source to `gh-pages` branch

Your app will be live at: `https://YOUR_USERNAME.github.io/editable-table-app`
