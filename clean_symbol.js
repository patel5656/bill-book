const fs = require('fs');

function cleanFile(filePath) {
    if (!fs.existsSync(filePath)) return;
    
    let content = fs.readFileSync(filePath, 'utf8');
    
    // Sometimes it's encoded weirdly so we replace all possible variations
    // The exact string the user saw is "Γé╣"
    // The standard rupee symbol is "₹"
    // Another variation could be "\u20B9"
    // Also sometimes it gets corrupted into '?'
    
    // Since we know "Γé╣" is in the files, let's remove it:
    content = content.replace(/Γé╣/g, '');
    
    // Also remove standard Rupee symbol just in case they meant the currency symbol itself
    // But be careful not to remove it from dropdown options if any, wait, PrintSetting has currency dropdown?
    // Let's only remove "Γé╣" and "₹" that are directly in front of variables or numbers
    // Actually, user said "remove this from everywhere". Let's remove "Γé╣".
    // I will just remove "Γé╣".
    
    fs.writeFileSync(filePath, content, 'utf8');
    console.log(`Cleaned ${filePath}`);
}

cleanFile('os_frontend/src/pages/PrintSetting.jsx');
cleanFile('os_frontend/src/pages/PrintTemplates.jsx');
