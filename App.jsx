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
