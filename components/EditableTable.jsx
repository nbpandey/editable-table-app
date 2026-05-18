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
