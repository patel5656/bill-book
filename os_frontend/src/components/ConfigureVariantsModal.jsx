import React, { useState } from 'react';
import { X, Settings } from 'lucide-react';

export function ConfigureVariantsModal({ isOpen, onClose }) {
  const [variants, setVariants] = useState([]);
  const [newVariant, setNewVariant] = useState({
    size: '',
    color: '',
    qty: '',
    barcode: '',
    mrp: '',
    saleRate: ''
  });

  if (!isOpen) return null;

  const handleAddVariant = () => {
    if (!newVariant.size && !newVariant.color) {
      alert("Please enter at least a size or color.");
      return;
    }
    setVariants([...variants, { ...newVariant, id: Date.now() }]);
    setNewVariant({
      size: '',
      color: '',
      qty: '',
      barcode: '',
      mrp: '',
      saleRate: ''
    });
  };

  const handleRemoveVariant = (id) => {
    setVariants(variants.filter(v => v.id !== id));
  };

  return (
    <div className="fixed inset-0 bg-black/50 z-[60] flex items-center justify-center p-4">
      <div className="bg-gray-50 rounded shadow-xl w-full max-w-[650px] overflow-hidden flex flex-col max-h-[90vh]">
        {/* Header */}
        <div className="bg-[#4F46E5] px-4 py-3 flex items-center justify-between text-white shrink-0">
          <div className="flex items-center gap-2">
            <Settings className="w-4 h-4" />
            <h2 className="font-bold text-[14px]">Configure Product Variants</h2>
          </div>
          <button onClick={onClose} className="hover:text-gray-200 transition-colors">
            <X className="w-5 h-5" />
          </button>
        </div>

        {/* Body */}
        <div className="p-5 flex-1 overflow-y-auto bg-white">
          
          <div className="mb-2">
            <h3 className="font-bold text-gray-800 text-[13px] mb-2">Current Variants ({variants.length})</h3>
            
            {variants.length === 0 ? (
              <div className="border border-dashed border-gray-300 rounded-[3px] p-4 flex items-center justify-center bg-gray-50">
                <p className="text-gray-500 italic text-[12px]">No variants added yet. Configure one using the form below.</p>
              </div>
            ) : (
              <div className="border border-gray-200 rounded-[3px] overflow-hidden">
                <table className="w-full text-left border-collapse">
                  <thead>
                    <tr className="bg-gray-50 border-b border-gray-200">
                      <th className="px-3 py-2 text-[12px] font-bold text-gray-600">Size/Color</th>
                      <th className="px-3 py-2 text-[12px] font-bold text-gray-600">Qty</th>
                      <th className="px-3 py-2 text-[12px] font-bold text-gray-600">Barcode</th>
                      <th className="px-3 py-2 text-[12px] font-bold text-gray-600">MRP / Sale</th>
                      <th className="px-3 py-2 text-[12px] font-bold text-gray-600 text-right">Action</th>
                    </tr>
                  </thead>
                  <tbody>
                    {variants.map((v) => (
                      <tr key={v.id} className="border-b border-gray-100 hover:bg-gray-50">
                        <td className="px-3 py-2 text-[12px] font-medium text-gray-800">
                          {v.size || '-'} {v.color ? `/ ${v.color}` : ''}
                        </td>
                        <td className="px-3 py-2 text-[12px] text-gray-600">{v.qty || 0}</td>
                        <td className="px-3 py-2 text-[12px] text-gray-600">{v.barcode || '-'}</td>
                        <td className="px-3 py-2 text-[12px] text-gray-600">₹{v.mrp || 0} / ₹{v.saleRate || 0}</td>
                        <td className="px-3 py-2 text-[12px] text-right">
                          <button onClick={() => handleRemoveVariant(v.id)} className="text-red-500 hover:text-red-700">
                            <X className="w-4 h-4 inline" />
                          </button>
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            )}
          </div>

          <div className="border border-blue-100 rounded-[3px] p-4 mt-4 bg-gray-50/50">
            <h3 className="font-bold text-[#2a247a] text-[13px] mb-4">Add New Variant</h3>
            
            <div className="grid grid-cols-3 gap-4">
              <div className="flex flex-col gap-1">
                <label className="text-[12px] font-bold text-gray-800">Size</label>
                <input 
                  type="text" 
                  value={newVariant.size}
                  onChange={(e) => setNewVariant({...newVariant, size: e.target.value})}
                  placeholder="Type size (e.g. M)"
                  className="w-full border border-gray-300 rounded-[3px] px-2 py-1.5 text-[12px] outline-none text-gray-800 bg-white"
                />
              </div>
              
              <div className="flex flex-col gap-1">
                <label className="text-[12px] font-bold text-gray-800">Color</label>
                <input 
                  type="text" 
                  value={newVariant.color}
                  onChange={(e) => setNewVariant({...newVariant, color: e.target.value})}
                  placeholder="Type color (e.g. Red)"
                  className="w-full border border-gray-300 rounded-[3px] px-2 py-1.5 text-[12px] outline-none text-gray-800 bg-white"
                />
              </div>

              <div className="flex flex-col gap-1">
                <label className="text-[12px] font-bold text-gray-800">Number (Qty)</label>
                <input 
                  type="number" 
                  value={newVariant.qty}
                  onChange={(e) => setNewVariant({...newVariant, qty: e.target.value})}
                  placeholder="0"
                  className="w-full border border-gray-300 rounded-[3px] px-2 py-1.5 text-[12px] outline-none text-gray-800 bg-white"
                />
              </div>

              <div className="flex flex-col gap-1">
                <label className="text-[12px] font-bold text-gray-800">Barcode</label>
                <input 
                  type="text" 
                  value={newVariant.barcode}
                  onChange={(e) => setNewVariant({...newVariant, barcode: e.target.value})}
                  placeholder="Scan or enter barcode"
                  className="w-full border border-gray-300 rounded-[3px] px-2 py-1.5 text-[12px] outline-none text-gray-800 bg-white"
                />
              </div>

              <div className="flex flex-col gap-1">
                <label className="text-[12px] font-bold text-gray-800">MRP (₹)</label>
                <input 
                  type="text" 
                  value={newVariant.mrp}
                  onChange={(e) => setNewVariant({...newVariant, mrp: e.target.value})}
                  placeholder="0.00"
                  className="w-full border border-gray-300 rounded-[3px] px-2 py-1.5 text-[12px] outline-none text-gray-800 bg-white"
                />
              </div>

              <div className="flex flex-col gap-1">
                <label className="text-[12px] font-bold text-gray-800">Sale Rate (₹)</label>
                <input 
                  type="text" 
                  value={newVariant.saleRate}
                  onChange={(e) => setNewVariant({...newVariant, saleRate: e.target.value})}
                  placeholder="0.00"
                  className="w-full border border-gray-300 rounded-[3px] px-2 py-1.5 text-[12px] outline-none text-gray-800 bg-white"
                />
              </div>
            </div>

            <div className="flex justify-end mt-5">
              <button 
                onClick={handleAddVariant}
                className="bg-[#28a745] hover:bg-[#218838] text-white px-4 py-1.5 rounded-[3px] text-[13px] font-bold transition-colors"
              >
                Add Variant
              </button>
            </div>
          </div>

        </div>

        {/* Footer */}
        <div className="px-5 py-3 border-t border-gray-200 bg-white flex justify-end shrink-0">
          <button 
            onClick={onClose}
            className="bg-[#4F46E5] hover:bg-[#4338ca] text-white px-6 py-2 rounded-[3px] text-[13px] font-bold transition-colors"
          >
            Done
          </button>
        </div>
      </div>
    </div>
  );
}
