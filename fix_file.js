const fs = require('fs');

const data = fs.readFileSync('original_print_setting.jsx', 'utf16le');

let result = data.replace(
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

result = result.replace(
    "{transactionType === 'General Template' ? (",
    "{(transactionType === 'General Template' && pdfFormat !== 'Thermal Print') ? ("
);

result = result.replace(
    ") : (transactionType === 'Glass Template' || pdfFormat !== 'Thermal Print') ? (",
    ") : (transactionType === 'Glass Template' && pdfFormat !== 'Thermal Print') ? ("
);

// We had one more replace needed because previously the condition was:
// `) : transactionType === 'Glass Template' ? (` in the true original before my very first change!
// Let's check if the true original had `|| pdfFormat !== 'Thermal Print'`
// Well, `original_print_setting.jsx` was a snapshot AFTER my first changes!
// So it already has:
// `{(transactionType === 'Glass Template' || pdfFormat !== 'Thermal Print') ? (`
// Because I had deleted the General Template branch!
// WAIT! I deleted the General Template branch in the very first step of the session!
// That means `original_print_setting.jsx` DOES NOT HAVE the General Template branch!

fs.writeFileSync('temp_check.txt', result, 'utf-8');
