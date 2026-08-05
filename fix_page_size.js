const fs = require('fs');

const file = fs.readFileSync('os_frontend/src/pages/PrintSetting.jsx', 'utf-8');
const lines = file.split('\n');

let menuItemsFound = false;
for(let i = 0; i < lines.length; i++) {
    if(lines[i].includes('Menu Items')) {
        menuItemsFound = true;
        break;
    }
}

if (!menuItemsFound) {
    const originalFile = fs.readFileSync('original_print_setting.jsx', 'utf-8');
    const originalLines = originalFile.split('\n');
    let startIdx = -1;
    let endIdx = -1;
    for(let i = 0; i < originalLines.length; i++) {
        if(originalLines[i].includes('{/* Page Size */}')) {
            startIdx = i;
        }
        if(originalLines[i].includes('Menu Items') && startIdx !== -1) {
            // Find end of Menu Items
            for(let j = i; j < originalLines.length; j++) {
                if(originalLines[j].includes('</div>')) {
                    if(originalLines[j+1] && originalLines[j+1].includes('</div>')) {
                        endIdx = j+1;
                        break;
                    }
                }
            }
            break;
        }
    }

    if(startIdx !== -1 && endIdx !== -1) {
        let blockToInsert = originalLines.slice(startIdx, endIdx + 1).join('\n');
        blockToInsert = blockToInsert.replace("setPageSize('2inch')", "(() => { setPageSize('2inch'); setPdfFormat('Thermal Print'); })()");
        blockToInsert = blockToInsert.replace("setPageSize('3inch')", "(() => { setPageSize('3inch'); setPdfFormat('Thermal Print'); })()");
        blockToInsert = blockToInsert.replace("setPageSize('4inch')", "(() => { setPageSize('4inch'); setPdfFormat('Thermal Print'); })()");
        
        let targetStart = -1;
        let targetEnd = -1;
        for(let i = 0; i < lines.length; i++) {
            if(lines[i].includes('A4 Half')) {
                // Find closing tags for the pdfFormat dropdown
                for(let j = i; j < lines.length; j++) {
                    if(lines[j].includes('/>')) {
                        if(lines[j+1].includes('</div>')) {
                            targetStart = j+2;
                            break;
                        }
                    }
                }
                break;
            }
        }
        
        for(let i = targetStart; i < lines.length; i++) {
            if(lines[i].includes('{/* Right Column Preview */}')) {
                targetEnd = i - 1; // Before the Right Column Preview
                break;
            }
        }

        if(targetStart !== -1 && targetEnd !== -1) {
            const newLines = [
                ...lines.slice(0, targetStart),
                blockToInsert,
                ...lines.slice(targetEnd)
            ];
            fs.writeFileSync('os_frontend/src/pages/PrintSetting.jsx', newLines.join('\n'), 'utf-8');
            console.log('Successfully restored Menu Items and updated Page Size handlers!');
        } else {
            console.log('Could not find target boundaries');
        }
    } else {
        console.log('Could not find original boundaries');
    }
} else {
    console.log('Menu Items already exists.');
}
