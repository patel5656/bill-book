const fs = require('fs');

function cleanFile(filePath) {
    if (!fs.existsSync(filePath)) return;
    let content = fs.readFileSync(filePath, 'utf8');
    
    // Remove the normal Rupee symbol as well since that's what's causing the garbled text for the user
    content = content.replace(/₹/g, '');
    content = content.replace(/Γé╣/g, ''); // Just to be totally sure
    
    fs.writeFileSync(filePath, content, 'utf8');
    console.log(`Cleaned ₹ from ${filePath}`);
}

cleanFile('os_frontend/src/pages/PrintSetting.jsx');
cleanFile('os_frontend/src/pages/PrintTemplates.jsx');
