const fs = require('fs');
const file = 'os_frontend/src/pages/PrintSetting.jsx';
let content = fs.readFileSync(file, 'utf8');

// There are two closing divs at the end of the modal.
// We need to remove one of them.
content = content.replace('             </div>\n                </div>\n\n                {/* Selected Footer */}', '                </div>\n\n                {/* Selected Footer */}');

fs.writeFileSync(file, content, 'utf8');
