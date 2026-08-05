const fs = require('fs');

const file = 'os_frontend/src/pages/PrintSetting.jsx';
const lines = fs.readFileSync(file, 'utf8').split('\n');

// Find the main preview bounds precisely
const startIdx = lines.findIndex(line => line.includes('{/* 1. Header Section */}'));
let endIdx = lines.findIndex((line, i) => i > startIdx && line.includes('</div>') && lines[i+1] && lines[i+1].includes(') : ('));
// wait, line 715 is `             </div>` and line 716 is `          ) : (`
if (endIdx === -1) {
  // Let's just find `           ) : (`
  endIdx = lines.findIndex((line, i) => i > startIdx && line.includes(') : (')) - 1;
}

const mainPreviewLines = lines.slice(startIdx, endIdx + 1);

// Find the modal preview bounds
const mStartIdx = lines.findIndex(line => line.includes('{/* Receipt Content */}')) + 1; // Start replacing after the marker
const mEndIdx = lines.findIndex((line, i) => i > mStartIdx && line.includes('{/* Selected Footer */}')) - 1; // End replacing before the footer

if (startIdx !== -1 && endIdx !== -1 && mStartIdx !== 0 && mEndIdx !== -2) {
  // Wrap main preview in a div to maintain the flex layout inside the modal
  const newModalLines = [
    '                <div className="p-8 flex-1 flex flex-col bg-white text-black">',
    ...mainPreviewLines,
    '                </div>'
  ];
  
  const newLines = [
    ...lines.slice(0, mStartIdx),
    ...newModalLines,
    ...lines.slice(mEndIdx + 1)
  ];
  
  fs.writeFileSync(file, newLines.join('\n'), 'utf8');
  console.log('Successfully copied main preview lines to modal preview!');
} else {
  console.log('Could not find bounds!', { startIdx, endIdx, mStartIdx, mEndIdx });
}
