const fs = require('fs');

const file = 'os_frontend/src/pages/PrintSetting.jsx';
let content = fs.readFileSync(file, 'utf8');

// 1. Add Check icon import if missing
if (!content.includes('import { Check ')) {
  content = content.replace('import { ', 'import { Check, ');
}

// 2. Import templates
if (!content.includes('import { Template1')) {
  content = content.replace(
    'import { Printer, RotateCcw, Save, X, Edit, LayoutDashboard, Copy, Trash2, Mail, Phone, MapPin, Globe } from \'lucide-react\';',
    'import { Printer, RotateCcw, Save, X, Edit, LayoutDashboard, Copy, Trash2, Mail, Phone, MapPin, Globe } from \'lucide-react\';\nimport { Template1, Template2, Template3, Template4, Template5 } from \'./PrintTemplates\';'
  );
}

// 3. Inject state
if (!content.includes('const [tempSelectedFormat, setTempSelectedFormat]')) {
  content = content.replace(
    'const [isInvoiceTemplateModalOpen, setIsInvoiceTemplateModalOpen] = useState(false);',
    'const [isInvoiceTemplateModalOpen, setIsInvoiceTemplateModalOpen] = useState(false);\n  const [tempSelectedFormat, setTempSelectedFormat] = useState(transactionType);'
  );
}

// 4. Extract Main Preview Content
// Let's grab it directly using a regex or split.
// The main preview starts at: <div className="w-full flex flex-col border-b border-black">
// and ends right before: </div>\n           </div>\n         )\n
const lines = content.split('\n');
const startIdx = lines.findIndex(l => l.includes('<div className="w-full flex flex-col border-b border-black">'));
// Find the first </div> that is at the same indentation (13 spaces). 
let endIdx = -1;
for (let i = startIdx + 1; i < lines.length; i++) {
  if (lines[i] === '             </div>') {
    endIdx = i;
    break;
  }
}

const mainPreviewLines = lines.slice(startIdx, endIdx);
const mainPreviewStr = mainPreviewLines.join('\n');

// 5. Replace Modal UI
const modalStartStr = '{/* Invoice Template Modal */}';
const modalEndStr = '{/* Header Settings Drawer */}';
const modalStart = content.indexOf(modalStartStr);
const modalEnd = content.indexOf(modalEndStr);

if (modalStart !== -1 && modalEnd !== -1) {
  const newModal = `
      {/* Invoice Template Modal */}
      {isInvoiceTemplateModalOpen && (
        <div className="fixed inset-0 z-50 flex flex-col items-center justify-center bg-black/40 backdrop-blur-sm p-4 md:p-8">
          <div className="bg-[#ffffff] rounded-[6px] shadow-2xl w-full max-w-[1000px] h-full flex flex-col overflow-hidden">
            
            {/* Modal Header */}
            <div className="px-6 py-4 flex items-center justify-between border-b border-[#e5e7eb]">
              <div>
                <h3 className="text-[#1f2937] font-bold text-[18px]">Invoice Format</h3>
                <p className="text-[#6b7280] text-[13px]">Choose the layout used when this document is printed or downloaded as PDF.</p>
              </div>
              <button onClick={() => setIsInvoiceTemplateModalOpen(false)} className="text-[#6b7280] hover:text-[#374151] transition-colors">
                <X className="w-5 h-5" strokeWidth={2} />
              </button>
            </div>
            
            {/* Modal Body (Grid of templates) */}
            <div className="flex-1 overflow-y-auto p-8 bg-[#f3f4f6]">
              <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
                
                {['General Template', 'Template1', 'Template2', 'Template3', 'Template4', 'Template5'].map((templateName) => (
                  <div 
                    key={templateName}
                    onClick={() => setTempSelectedFormat(templateName)}
                    className={\`relative bg-white rounded-[8px] cursor-pointer transition-all duration-200 overflow-hidden shadow-sm flex flex-col
                      \${tempSelectedFormat === templateName ? 'border-[3px] border-[#4F46E5] ring-2 ring-[#4F46E5]/20 scale-[1.02] shadow-lg' : 'border border-gray-200 hover:border-[#4F46E5]/50 hover:shadow-md'}\`}
                  >
                    <div className="h-[350px] w-full relative bg-white overflow-hidden pointer-events-none">
                      <div className="absolute top-0 left-0 w-[400%] h-[400%] transform scale-[0.25] origin-top-left flex items-start justify-center p-8 bg-gray-50">
                        <div className="w-[800px] bg-white shadow-md border border-gray-200 text-[#000000]" style={templateName === 'General Template' ? { ...getFormatStyles(), fontFamily: 'Arial, sans-serif' } : {}}>
                          {templateName === 'General Template' && (
                            <div className="bg-[#ffffff] text-[#000000] text-[11px]" style={{ ...getFormatStyles(), fontFamily: 'Arial, sans-serif' }}>
${mainPreviewStr}
                            </div>
                          )}
                          {templateName === 'Template1' && <Template1 {...{ previewInvoice, parsedItems, totalQty, totalTaxable, totalFinal, qrCodeUrl, allPrintSettings, headerSettings, tableSettings, footerSettings, customization, transactionType, transactionType2 }} />}
                          {templateName === 'Template2' && <Template2 {...{ previewInvoice, parsedItems, totalQty, totalTaxable, totalFinal, qrCodeUrl, allPrintSettings, headerSettings, tableSettings, footerSettings, customization, transactionType, transactionType2 }} />}
                          {templateName === 'Template3' && <Template3 {...{ previewInvoice, parsedItems, totalQty, totalTaxable, totalFinal, qrCodeUrl, allPrintSettings, headerSettings, tableSettings, footerSettings, customization, transactionType, transactionType2 }} />}
                          {templateName === 'Template4' && <Template4 {...{ previewInvoice, parsedItems, totalQty, totalTaxable, totalFinal, qrCodeUrl, allPrintSettings, headerSettings, tableSettings, footerSettings, customization, transactionType, transactionType2 }} />}
                          {templateName === 'Template5' && <Template5 {...{ previewInvoice, parsedItems, totalQty, totalTaxable, totalFinal, qrCodeUrl, allPrintSettings, headerSettings, tableSettings, footerSettings, customization, transactionType, transactionType2 }} />}
                        </div>
                      </div>
                    </div>
                    {tempSelectedFormat === templateName && (
                      <div className="absolute top-4 right-4 bg-[#4F46E5] text-white rounded-full p-1 shadow-md">
                        <Check className="w-5 h-5" strokeWidth={3} />
                      </div>
                    )}
                  </div>
                ))}

              </div>
            </div>
            
            {/* Modal Footer */}
            <div className="px-6 py-4 flex gap-3 border-t border-[#e5e7eb] bg-white">
              <button 
                type="button"
                onClick={async () => {
                  setTransactionType(tempSelectedFormat);
                  const success = await handleDownloadPdf(true);
                  if (success) {
                    setIsInvoiceTemplateModalOpen(false);
                    alert('Print Template saved and downloaded successfully!');
                  }
                }}
                className="bg-[#4F46E5] hover:bg-[#4338ca] text-[#ffffff] px-8 py-2 rounded-[6px] text-[16px] font-bold transition-colors shadow-sm"
              >
                Save
              </button>
              <button 
                type="button"
                onClick={() => setIsInvoiceTemplateModalOpen(false)}
                className="bg-[#e9ecef] hover:bg-[#dde0e3] text-[#4F46E5] px-8 py-2 rounded-[6px] text-[14px] font-bold transition-colors"
              >
                Back
              </button>
            </div>

          </div>
        </div>
      )}
      
      `;
  
  content = content.substring(0, modalStart) + newModal + content.substring(modalEnd);
}

// 6. Update the main preview area to render based on transactionType!
// In PrintSetting.jsx, the main preview area is wrapped in:
// {pdfFormat !== 'Thermal Print' ? (
//    <div ref={previewRef} ... > ... </div>
// ) : ( ... )}
const mainPreviewWrapperStart = content.indexOf('<div \n               ref={previewRef}');
if (mainPreviewWrapperStart !== -1) {
    // We will find the whole preview div and replace it with conditional logic.
    // It's probably easier to just replace `{/* 1. Header Section */}` through the end of it?
    // Actually, we can just replace the whole `<div ref={previewRef} ...>` up to its `</div>`.
    
    // Instead of complex string manipulation, let's just make the main preview conditionally render the templates inside the `previewRef` div!
    
    const previewStart = content.indexOf('{/* 1. Header Section */}');
    const previewEnd = content.indexOf('             </div>\n           )\n         )}');
    
    if (previewStart !== -1 && previewEnd !== -1) {
        const newMainPreview = \`
               {transactionType === 'General Template' && (
                 <>
\${mainPreviewStr}
                 </>
               )}
               {transactionType === 'Template1' && <Template1 {...{ previewInvoice, parsedItems, totalQty, totalTaxable, totalFinal, qrCodeUrl, allPrintSettings, headerSettings, tableSettings, footerSettings, customization, transactionType, transactionType2 }} />}
               {transactionType === 'Template2' && <Template2 {...{ previewInvoice, parsedItems, totalQty, totalTaxable, totalFinal, qrCodeUrl, allPrintSettings, headerSettings, tableSettings, footerSettings, customization, transactionType, transactionType2 }} />}
               {transactionType === 'Template3' && <Template3 {...{ previewInvoice, parsedItems, totalQty, totalTaxable, totalFinal, qrCodeUrl, allPrintSettings, headerSettings, tableSettings, footerSettings, customization, transactionType, transactionType2 }} />}
               {transactionType === 'Template4' && <Template4 {...{ previewInvoice, parsedItems, totalQty, totalTaxable, totalFinal, qrCodeUrl, allPrintSettings, headerSettings, tableSettings, footerSettings, customization, transactionType, transactionType2 }} />}
               {transactionType === 'Template5' && <Template5 {...{ previewInvoice, parsedItems, totalQty, totalTaxable, totalFinal, qrCodeUrl, allPrintSettings, headerSettings, tableSettings, footerSettings, customization, transactionType, transactionType2 }} />}
\`;
        content = content.substring(0, previewStart) + newMainPreview + content.substring(previewEnd);
    }
}

fs.writeFileSync(file, content, 'utf8');
console.log('Script completed successfully!');
