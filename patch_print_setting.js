const fs = require('fs');
const data = fs.readFileSync('original_print_setting.jsx', 'utf16le');

let result = data;
result = result.replace(
    "onClick={() => setPageSize('2inch')}",
    "onClick={() => { setPageSize('2inch'); setPdfFormat('Thermal Print'); }}"
);

result = result.replace(
    "onClick={() => setPageSize('3inch')}",
    "onClick={() => { setPageSize('3inch'); setPdfFormat('Thermal Print'); }}"
);

result = result.replace(
    "onClick={() => setPageSize('4inch')}",
    "onClick={() => { setPageSize('4inch'); setPdfFormat('Thermal Print'); }}"
);

// We also need to fix the thermal print bug we found, where it wouldn't render if it was Glass Template + Thermal Print.
// Wait, the true original was: `{(transactionType === 'Glass Template' || pdfFormat !== 'Thermal Print') ? (`
// Let's change it so that Thermal Print works properly!
result = result.replace(
    "{(transactionType === 'Glass Template' || pdfFormat !== 'Thermal Print') ? (",
    "{pdfFormat !== 'Thermal Print' ? ("
);

// Save to the actual file!
fs.writeFileSync('os_frontend/src/pages/PrintSetting.jsx', result, 'utf-8');
console.log('Successfully recovered and patched PrintSetting.jsx!');
