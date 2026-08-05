const fs = require('fs');
const content = fs.readFileSync('os_frontend/rebuild_t1.cjs', 'utf8');
const t1Start = content.indexOf('const newT1 = `');
const endStr = '`;\n\n  const newT1_with_imports'; // Wait, let me check what it ends with.
// Better, just split by backticks.
const backtickStart = content.indexOf('`', t1Start);
const backtickEnd = content.lastIndexOf('`');
const templateString = content.substring(backtickStart + 1, backtickEnd);

fs.writeFileSync('os_frontend/src/pages/PrintTemplates.jsx', "import React from 'react';\n\n" + templateString, 'utf8');
console.log('Successfully wrote PrintTemplates.jsx');
