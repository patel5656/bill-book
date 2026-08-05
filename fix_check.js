const fs = require('fs');

const file = 'os_frontend/src/pages/PrintSetting.jsx';
let content = fs.readFileSync(file, 'utf8');

// Fix duplicate Check import
content = content.replace('import { Check, Check,', 'import { Check,');
content = content.replace('import { Check, Check,', 'import { Check,');

fs.writeFileSync(file, content, 'utf8');
console.log('Fixed double Check import!');
