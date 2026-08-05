const fs = require('fs');

const file = 'os_frontend/src/pages/PrintSetting.jsx';
let content = fs.readFileSync(file, 'utf8');

// Fix the array of templates in the modal
content = content.replace(
  "{['General Template', 'Template1', 'Template2', 'Template3', 'Template4', 'Template5'].map((templateName) => (",
  "{['General Template', 'Glass Template'].map((templateName) => ("
);

// Fix the thumbnail conditional render
content = content.replace(
  "{templateName === 'Template1' && <Template1 {...{ previewInvoice, parsedItems, totalQty, totalTaxable, totalFinal, qrCodeUrl, allPrintSettings, headerSettings, tableSettings, footerSettings, customization, transactionType, transactionType2 }} />}",
  "{templateName === 'Glass Template' && <Template1 {...{ previewInvoice, parsedItems, totalQty, totalTaxable, totalFinal, qrCodeUrl, allPrintSettings, headerSettings, tableSettings, footerSettings, customization, transactionType, transactionType2 }} />}"
);

// Remove the other thumbnail conditional renders
content = content.replace(/\{templateName === 'Template[2-5]'.*\n/g, '');

// Fix the main preview conditional render
content = content.replace(
  "{transactionType === 'Template1' && <Template1 {...{ previewInvoice, parsedItems, totalQty, totalTaxable, totalFinal, qrCodeUrl, allPrintSettings, headerSettings, tableSettings, footerSettings, customization, transactionType, transactionType2 }} />}",
  "{transactionType === 'Glass Template' && <Template1 {...{ previewInvoice, parsedItems, totalQty, totalTaxable, totalFinal, qrCodeUrl, allPrintSettings, headerSettings, tableSettings, footerSettings, customization, transactionType, transactionType2 }} />}"
);

// Remove the other main preview conditional renders
content = content.replace(/\{transactionType === 'Template[2-5]'.*\n/g, '');

// Fix the import at the top
content = content.replace(
  "import { Template1, Template2, Template3, Template4, Template5 } from './PrintTemplates';",
  "import { Template1 } from './PrintTemplates';"
);

fs.writeFileSync(file, content, 'utf8');
console.log('Fixed to only use General Template and Glass Template!');
