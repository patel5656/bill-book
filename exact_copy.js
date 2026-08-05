const fs = require('fs');

const file = 'os_frontend/src/pages/PrintSetting.jsx';
const lines = fs.readFileSync(file, 'utf8').split('\n');

const mainPreviewLines = lines.slice(461, 723); // lines 462 to 723 (0-indexed)

const newModalLines = [
  '                <div className="p-8 flex-1 flex flex-col bg-white text-black">',
  ...mainPreviewLines,
  '                </div>'
];

// replace lines 1405 to 1517 (indices 1404 to 1516)
const newLines = [
  ...lines.slice(0, 1404),
  ...newModalLines,
  ...lines.slice(1517)
];

fs.writeFileSync(file, newLines.join('\n'), 'utf8');
console.log('Done replacing exactly!');
