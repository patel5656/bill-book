const fs = require('fs');

const file = 'os_frontend/src/pages/PrintSetting.jsx';
let lines = fs.readFileSync(file, 'utf8').split('\n');

// 1. Add Check icon import if missing
if (!lines.some(l => l.includes('import { Check '))) {
  // Add Check to the lucide-react import
  const lucideIndex = lines.findIndex(l => l.includes('from \'lucide-react\''));
  if (lucideIndex !== -1) {
    lines[lucideIndex] = lines[lucideIndex].replace('import { ', 'import { Check, ');
  }
}

// 2. Import templates
if (!lines.some(l => l.includes('import { Template1'))) {
  const importSection = lines.findIndex(l => l.startsWith('import '));
  lines.splice(importSection, 0, "import { Template1, Template2, Template3, Template4, Template5 } from './PrintTemplates';");
}

// 3. Find the modal definition and update it
const modalStartIndex = lines.findIndex(l => l.includes('{/* Invoice Template Modal */}'));
const modalEndIndex = lines.findIndex((l, i) => i > modalStartIndex && l.includes('{/* Header Settings Drawer */}'));

if (modalStartIndex !== -1 && modalEndIndex !== -1) {
  // We need to extract the existing main preview component to reuse it as "General Template" inside the thumbnail
  const mainPreviewStart = lines.findIndex(l => l.includes('<div className="w-full flex flex-col border-b border-black">'));
  const mainPreviewEnd = lines.findIndex((l, i) => i > mainPreviewStart && l.includes('{/* Selected Footer */}')) - 2;
  
  const mainPreviewLines = lines.slice(mainPreviewStart, mainPreviewEnd);

  // We need to inject state for tempSelectedFormat
  // Let's find: const [isInvoiceTemplateModalOpen, setIsInvoiceTemplateModalOpen] = useState(false);
  const stateIndex = lines.findIndex(l => l.includes('const [isInvoiceTemplateModalOpen, setIsInvoiceTemplateModalOpen]'));
  if (stateIndex !== -1 && !lines[stateIndex + 1].includes('tempSelectedFormat')) {
    lines.splice(stateIndex + 1, 0, "  const [tempSelectedFormat, setTempSelectedFormat] = useState(transactionType);");
    
    // update the set tempSelectedFormat when modal opens
    // const handleOpenModal = ... or just set it when clicking
  }

  // Rewrite the modal lines
  const newModalLines = `
      {/* Invoice Template Modal */}
      {isInvoiceTemplateModalOpen && (
        <div className="fixed inset-0 z-50 flex flex-col items-center justify-center bg-black/40 backdrop-blur-sm p-4 md:p-8">
          <div className="bg-[#ffffff] rounded-[6px] shadow-2xl w-full max-w-6xl h-full flex flex-col overflow-hidden">
            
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
            <div className="flex-1 overflow-y-auto p-6 bg-[#f3f4f6]">
              <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                
                {['General Template', 'Template1', 'Template2', 'Template3', 'Template4', 'Template5'].map((templateName) => (
                  <div 
                    key={templateName}
                    onClick={() => setTempSelectedFormat(templateName)}
                    className={\`relative bg-white rounded-lg cursor-pointer transition-all duration-200 overflow-hidden shadow-sm flex flex-col
                      \${tempSelectedFormat === templateName ? 'border-2 border-[#4F46E5] ring-2 ring-[#4F46E5]/20 scale-[1.02] shadow-md' : 'border border-gray-200 hover:border-[#4F46E5]/50 hover:shadow-md'}\`}
                  >
                    <div className="h-[400px] w-full relative bg-white overflow-hidden pointer-events-none">
                      <div className="absolute top-0 left-0 w-[400%] h-[400%] transform scale-[0.25] origin-top-left flex items-start justify-center p-8">
                        <div className="w-[750px] bg-white border shadow-sm">
                          {templateName === 'General Template' && (
                            <div className="bg-[#ffffff] text-[#000000] text-[11px]" style={{ ...getFormatStyles(), fontFamily: 'Arial, sans-serif' }}>
${mainPreviewLines.map(l => '                              ' + l).join('\n')}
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
                      <div className="absolute top-3 right-3 bg-[#4F46E5] text-white rounded-full p-1.5 shadow-sm">
                        <Check className="w-4 h-4" strokeWidth={3} />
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
`.split('\n');

  lines.splice(modalStartIndex, modalEndIndex - modalStartIndex, ...newModalLines);
}

// 4. Also make sure the main preview (left pane) renders based on transactionType!
// Let's find the main preview area and update it to conditionally render.
const mainPreviewAreaStart = lines.findIndex(l => l.includes('<div className="flex-1 bg-[#fbfbfe] overflow-auto p-8 flex border-l-4 border-[#4F46E5]/10">'));
if (mainPreviewAreaStart !== -1) {
  // It's quite complex. The current layout is inline.
  // We can wrap the current inline layout inside `{transactionType === 'General Template' && ( ... )}`
  // And add the others.
  
  // Actually, we'll write a more precise script for the main preview conditionally.
}

fs.writeFileSync(file, lines.join('\n'), 'utf8');
console.log('Done script!');
