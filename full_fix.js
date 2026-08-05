const fs = require('fs');

const file = 'os_frontend/src/pages/PrintSetting.jsx';
let lines = fs.readFileSync(file, 'utf8').split('\n');

const mainPreviewLines = lines.slice(461, 723); // lines 462 to 723 (0-indexed)

const newModalLines = [
  '                <div className="p-8 flex-1 flex flex-col bg-[#ffffff] text-[#000000] text-[11px]" style={{ ...getFormatStyles(), fontFamily: \\\'Arial, sans-serif\\\' }}>',
  ...mainPreviewLines,
  '                </div>'
];

// replace lines 1405 to 1517 (indices 1404 to 1516)
const newLines = [
  ...lines.slice(0, 1404),
  ...newModalLines,
  ...lines.slice(1517)
];

let content = newLines.join('\n');

// Remove Header Columns
content = content.replace(/<th className="border-r border-black p-1 font-normal">Glass<\/th>\s*/g, '');
content = content.replace(/<th className="border-r border-black p-1 font-normal">Design<\/th>\s*/g, '');
content = content.replace(/<th className="border-r border-black p-1 font-normal">Labour<\/th>\s*/g, '');
content = content.replace(/<th className="border-r border-black p-1 font-normal">Polish<\/th>\s*/g, '');

// Remove Data Columns
content = content.replace(/<td className="border-r border-black p-1">\{item\.glass \|\| '-'}<\/td>\s*/g, '');
content = content.replace(/<td className="border-r border-black p-1">\{item\.design \|\| '-'}<\/td>\s*/g, '');
content = content.replace(/<td className="border-r border-black p-1">\{item\.labour \|\| '-'}<\/td>\s*/g, '');
content = content.replace(/<td className="border-r border-black p-1">\{item\.polish \|\| '-'}<\/td>\s*/g, '');

fs.writeFileSync(file, content, 'utf8');
console.log('Done replacing exactly with CSS fix and column removals!');
