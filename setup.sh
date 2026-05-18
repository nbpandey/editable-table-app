#!/bin/bash

# Create project directory structure
mkdir -p components

# Create App.jsx
cat > App.jsx << 'EOF'
import React, { useState, useEffect } from 'react';
import EditableTable from '@/components/EditableTable';

export default function App() {
  return (
    <div className="min-h-screen bg-gray-50 py-8 px-4">
      <div className="max-w-6xl mx-auto">
        <h1 className="text-3xl font-bold text-gray-900 mb-8">Contacts Manager</h1>
        <EditableTable />
      </div>
    </div>
  );
}
EOF

# Create main.jsx
cat > main.jsx << 'EOF'
import React from 'react'
import ReactDOM from 'react-dom/client'
import App from '@/App'
import '@/index.css'

ReactDOM.createRoot(document.getElementById('root')).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>,
)
EOF

# Create index.html
cat > index.html << 'EOF'
<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <link rel="icon" type="image/svg+xml" href="/vite.svg" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Editable Table App</title>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/main.jsx"></script>
  </body>
</html>
EOF

# Create index.css
cat > index.css << 'EOF'
@tailwind base;
@tailwind components;
@tailwind utilities;
EOF

# Create package.json
cat > package.json << 'EOF'
{
  "name": "editable-table-app",
  "private": true,
  "version": "0.0.1",
  "type": "module",
  "homepage": "https://YOUR_USERNAME.github.io/editable-table-app",
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview",
    "deploy": "npm run build && gh-pages -d dist"
  },
  "dependencies": {
    "react": "^18.2.0",
    "react-dom": "^18.2.0",
    "lucide-react": "^0.263.1"
  },
  "devDependencies": {
    "@vitejs/plugin-react": "^4.0.0",
    "vite": "^4.3.9",
    "tailwindcss": "^3.3.0",
    "postcss": "^8.4.24",
    "autoprefixer": "^10.4.14",
    "gh-pages": "^5.0.0"
  }
}
EOF

# Create vite.config.js
cat > vite.config.js << 'EOF'
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import path from 'path'

export default defineConfig({
  plugins: [react()],
  resolve: {
    alias: {
      '@': path.resolve(__dirname, './'),
    },
  },
  base: '/editable-table-app/',
})
EOF

# Create tailwind.config.js
cat > tailwind.config.js << 'EOF'
/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./App.jsx",
    "./components/**/*.{js,jsx}",
  ],
  theme: {
    extend: {},
  },
  plugins: [],
}
EOF

# Create postcss.config.js
cat > postcss.config.js << 'EOF'
export default {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
}
EOF

# Create .gitignore
cat > .gitignore << 'EOF'
node_modules
dist
.DS_Store
*.local
EOF

# Create README.md
cat > README.md << 'EOF'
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
EOF

# Create components/EditableTable.jsx
cat > components/EditableTable.jsx << 'EOF'
import React, { useState, useEffect } from 'react';
import { Trash2, Plus, Check, X } from 'lucide-react';

const STORAGE_KEY = 'contacts_data';

const DEFAULT_DATA = [
  { id: 1, name: 'John Doe', email: 'john@example.com', phone: '555-0101' },
  { id: 2, name: 'Jane Smith', email: 'jane@example.com', phone: '555-0102' },
  { id: 3, name: 'Bob Johnson', email: 'bob@example.com', phone: '555-0103' },
];

export default function EditableTable() {
  const [data, setData] = useState([]);
  const [editingId, setEditingId] = useState(null);
  const [editValues, setEditValues] = useState({});

  // Load data from localStorage on mount
  useEffect(() => {
    const stored = localStorage.getItem(STORAGE_KEY);
    if (stored) {
      setData(JSON.parse(stored));
    } else {
      setData(DEFAULT_DATA);
      localStorage.setItem(STORAGE_KEY, JSON.stringify(DEFAULT_DATA));
    }
  }, []);

  // Save data to localStorage whenever it changes
  const saveData = (newData) => {
    setData(newData);
    localStorage.setItem(STORAGE_KEY, JSON.stringify(newData));
  };

  const handleAddRow = () => {
    const newId = Math.max(...data.map(d => d.id), 0) + 1;
    const newRow = { id: newId, name: '', email: '', phone: '' };
    saveData([...data, newRow]);
  };

  const handleEdit = (row) => {
    setEditingId(row.id);
    setEditValues(row);
  };

  const handleSaveEdit = () => {
    const updated = data.map(row =>
      row.id === editingId ? editValues : row
    );
    saveData(updated);
    setEditingId(null);
    setEditValues({});
  };

  const handleCancelEdit = () => {
    setEditingId(null);
    setEditValues({});
  };

  const handleDelete = (id) => {
    if (window.confirm('Are you sure you want to delete this contact?')) {
      saveData(data.filter(row => row.id !== id));
    }
  };

  const handleInputChange = (field, value) => {
    setEditValues(prev => ({
      ...prev,
      [field]: value
    }));
  };

  return (
    <div className="bg-white rounded-lg shadow">
      <div className="p-6 border-b border-gray-200 flex justify-between items-center">
        <h2 className="text-xl font-semibold text-gray-900">Contacts</h2>
        <button
          onClick={handleAddRow}
          className="flex items-center gap-2 bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg transition"
        >
          <Plus size={20} />
          Add Contact
        </button>
      </div>

      <div className="overflow-x-auto">
        <table className="w-full">
          <thead>
            <tr className="bg-gray-100 border-b border-gray-200">
              <th className="px-6 py-3 text-left text-sm font-semibold text-gray-900">Name</th>
              <th className="px-6 py-3 text-left text-sm font-semibold text-gray-900">Email</th>
              <th className="px-6 py-3 text-left text-sm font-semibold text-gray-900">Phone</th>
              <th className="px-6 py-3 text-left text-sm font-semibold text-gray-900">Actions</th>
            </tr>
          </thead>
          <tbody>
            {data.map((row) => (
              <tr key={row.id} className="border-b border-gray-200 hover:bg-gray-50">
                {editingId === row.id ? (
                  <>
                    <td className="px-6 py-4">
                      <input
                        type="text"
                        value={editValues.name}
                        onChange={(e) => handleInputChange('name', e.target.value)}
                        className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
                      />
                    </td>
                    <td className="px-6 py-4">
                      <input
                        type="email"
                        value={editValues.email}
                        onChange={(e) => handleInputChange('email', e.target.value)}
                        className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
                      />
                    </td>
                    <td className="px-6 py-4">
                      <input
                        type="tel"
                        value={editValues.phone}
                        onChange={(e) => handleInputChange('phone', e.target.value)}
                        className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
                      />
                    </td>
                    <td className="px-6 py-4">
                      <div className="flex gap-2">
                        <button
                          onClick={handleSaveEdit}
                          className="p-2 bg-green-600 hover:bg-green-700 text-white rounded-lg transition"
                          title="Save"
                        >
                          <Check size={18} />
                        </button>
                        <button
                          onClick={handleCancelEdit}
                          className="p-2 bg-gray-400 hover:bg-gray-500 text-white rounded-lg transition"
                          title="Cancel"
                        >
                          <X size={18} />
                        </button>
                      </div>
                    </td>
                  </>
                ) : (
                  <>
                    <td className="px-6 py-4 text-gray-900">{row.name}</td>
                    <td className="px-6 py-4 text-gray-900">{row.email}</td>
                    <td className="px-6 py-4 text-gray-900">{row.phone}</td>
                    <td className="px-6 py-4">
                      <div className="flex gap-2">
                        <button
                          onClick={() => handleEdit(row)}
                          className="px-3 py-2 bg-blue-600 hover:bg-blue-700 text-white rounded-lg text-sm transition"
                        >
                          Edit
                        </button>
                        <button
                          onClick={() => handleDelete(row.id)}
                          className="p-2 bg-red-600 hover:bg-red-700 text-white rounded-lg transition"
                          title="Delete"
                        >
                          <Trash2 size={18} />
                        </button>
                      </div>
                    </td>
                  </>
                )}
              </tr>
            ))}
          </tbody>
        </table>
      </div>

      {data.length === 0 && (
        <div className="text-center py-12">
          <p className="text-gray-500 text-lg">No contacts yet. Add one to get started!</p>
        </div>
      )}
    </div>
  );
}
EOF

echo "✅ Project setup complete!"
echo ""
echo "Next steps:"
echo "1. npm install"
echo "2. npm run dev"
echo ""
echo "Project structure created:"
echo "├── App.jsx"
echo "├── main.jsx"
echo "├── index.html"
echo "├── index.css"
echo "├── package.json"
echo "├── vite.config.js"
echo "├── tailwind.config.js"
echo "├── postcss.config.js"
echo "├── README.md"
echo "├── .gitignore"
echo "└── components/"
echo "    └── EditableTable.jsx"
