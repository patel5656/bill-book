const fs = require('fs');

const file = fs.readFileSync('os_frontend/src/pages/PrintTemplates.jsx', 'utf8');

// The file contains exactly export const Template1 = (props) => { ... }
// I will replace everything after export const Template1 = (props) => { (or similar) to the end of the file, since there are no other templates currently.
// Wait! Let's check how the file is structured first.

const newTemplate1 = `export const Template1 = ({ 
  previewInvoice, 
  parsedItems, 
  totalQty, 
  totalTaxable, 
  totalFinal, 
  transactionType2 
}) => {
  return (
    <div className="w-full flex flex-col font-sans text-[12px] bg-white p-4 box-border h-full text-[#1f2937]">
      <div className="font-bold text-[14px] text-blue-600 uppercase mb-4">{transactionType2}</div>
      <div className="font-bold text-[18px] mb-2">{previewInvoice?.companyName || 'Swayam Bill Book'}</div>
      <div className="text-[10px] uppercase font-bold">{previewInvoice?.companyAddress}</div>
      <div className="text-[10px] font-bold">Tel : {previewInvoice?.companyPhone} | {previewInvoice?.companyEmail}</div>
      <div className="text-[10px] font-bold mt-1">GSTIN: {previewInvoice?.companyGst}</div>
      
      <div className="w-full mt-4 flex justify-between font-bold text-[11px]">
        <div>Invoice no: {previewInvoice?.invoiceNo}</div>
        <div>Date: {previewInvoice?.date ? new Date(previewInvoice.date).toLocaleDateString('en-GB') : ''}</div>
      </div>
      
      <div className="mt-2 text-[11px] font-bold">
        <div>Customer: {previewInvoice?.customer?.name}</div>
        <div className="uppercase">ADDRESS: {previewInvoice?.customer?.address}</div>
        <div>GSTIN: {previewInvoice?.customer?.gstin}</div>
      </div>
      
      <div className="w-full border-b border-dashed border-gray-400 my-2"></div>
      
      <table className="w-full text-[11px] font-bold mt-2">
        <thead>
          <tr>
            <th className="text-left pb-2">Item Name</th>
            <th className="text-center pb-2">Qty</th>
            <th className="text-center pb-2">Rate</th>
            <th className="text-right pb-2">Amount</th>
          </tr>
        </thead>
        <tbody>
          {parsedItems.map((item, idx) => (
            <tr key={idx}>
              <td className="text-left py-1">{item.name}</td>
              <td className="text-center py-1">{item.qty}</td>
              <td className="text-center py-1">{item.rate || item.price}</td>
              <td className="text-right py-1">{Number(item.taxableValue || item.totalAmount || 0).toFixed(2)}</td>
            </tr>
          ))}
        </tbody>
      </table>
      
      <div className="w-full border-b border-dashed border-gray-400 my-2"></div>
      
      <div className="w-full flex font-bold text-[11px] py-1">
        <div className="flex-1 text-left">Total</div>
        <div className="flex-1 text-center pr-12">{totalQty.toFixed(2)}</div>
        <div className="flex-1 text-right">{totalTaxable.toFixed(2)}</div>
      </div>
      
      <div className="w-full border-b border-dashed border-gray-400 my-2"></div>
      
      <div className="flex flex-col w-full font-bold text-[11px] gap-1">
        <div className="flex w-full">
           <div className="w-24">CGST:</div>
           <div className="flex-1 text-right">{previewInvoice?.totalCgst ? Number(previewInvoice.totalCgst).toFixed(2) : '0.00'}</div>
        </div>
        <div className="flex w-full">
           <div className="w-24">SGST:</div>
           <div className="flex-1 text-right">{previewInvoice?.totalSgst ? Number(previewInvoice.totalSgst).toFixed(2) : '0.00'}</div>
        </div>
        <div className="flex w-full">
           <div className="w-24">IGST:</div>
           <div className="flex-1 text-right">{previewInvoice?.totalIgst ? Number(previewInvoice.totalIgst).toFixed(2) : '0.00'}</div>
        </div>
      </div>
      
    </div>
  );
};
`;

const imports = "import React from 'react';\n\n";

fs.writeFileSync('os_frontend/src/pages/PrintTemplates.jsx', imports + newTemplate1, 'utf8');
console.log('Successfully replaced PrintTemplates.jsx');
