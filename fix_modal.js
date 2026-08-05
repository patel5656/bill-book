const fs = require('fs');
const content = fs.readFileSync('os_frontend/src/pages/PrintSetting.jsx', 'utf8');

// Find the start of the main preview content
const previewStartMarker = '{/* 1. Header Section */}';
const previewStartIdx = content.indexOf(previewStartMarker);

// Find the end of the main preview content
const previewEndMarker = '{/* 5. Terms and Footer */}';
const previewEndIdx = content.indexOf(previewEndMarker, previewStartIdx);

// The end of the 5th section is the closing </div> of previewRef
const closingDivIdx = content.indexOf('</div>', content.indexOf('</div>', previewEndIdx) + 6) + 6;
// Actually, let's just use the exact known structure of Template1 from rebuild_t1.cjs!
// It's much safer!

const t1Content = fs.readFileSync('os_frontend/rebuild_t1.cjs', 'utf8');
const t1Start = t1Content.indexOf('{/* 1. Header Section */}');
const t1End = t1Content.lastIndexOf('</div>\n  );\n};');

const templateJsx = t1Content.substring(t1Start, t1End);

// Now replace the modal content in PrintSetting.jsx
const modalStartMarker = '{/* Receipt Content */}';
const modalEndMarker = '{/* Selected Footer */}';

const mStartIdx = content.indexOf(modalStartMarker);
const mEndIdx = content.indexOf(modalEndMarker);

if (mStartIdx !== -1 && mEndIdx !== -1) {
  const before = content.substring(0, mStartIdx);
  const after = content.substring(mEndIdx);
  
  // Create a wrapper for the complex layout inside the modal
  const newContent = before + modalStartMarker + '\n' + templateJsx + '\n' + after;
  
  fs.writeFileSync('os_frontend/src/pages/PrintSetting.jsx', newContent, 'utf8');
  console.log('Successfully updated modal in PrintSetting.jsx');
} else {
  console.log('Could not find modal markers.');
}
