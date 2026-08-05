const fs = require('fs');

const file = 'os_frontend/src/pages/PrintSetting.jsx';
let content = fs.readFileSync(file, 'utf8');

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
console.log('Removed Glass, Design, Labour, Polish from PrintSetting.jsx!');
