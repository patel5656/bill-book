const fs = require('fs');

const file = 'os_frontend/src/pages/PrintSetting.jsx';
let content = fs.readFileSync(file, 'utf8');

if (!content.includes('import { Template1')) {
  content = content.replace(
    "import apiClient from '../api/apiClient';",
    "import apiClient from '../api/apiClient';\nimport { Template1, Template2, Template3, Template4, Template5 } from './PrintTemplates';"
  );
  
  fs.writeFileSync(file, content, 'utf8');
  console.log('Added imports successfully!');
} else {
  console.log('Imports already exist!');
}
