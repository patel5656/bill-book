const fs = require('fs');

const file = 'os_frontend/src/pages/PrintSetting.jsx';
const content = fs.readFileSync(file, 'utf8');

// 1. Extract the main preview
const startMarker = '{/* 1. Header Section */}';
const startIdx = content.indexOf(startMarker);

// Find the end of main preview. It ends after the 5th section.
const endMarker = '{/* 5. Terms and Footer */}';
let endIdx = content.indexOf(endMarker);
// Find the closing </div> of the terms section
endIdx = content.indexOf('</div>', endIdx);
// Find the closing </div> of the wrapper
endIdx = content.indexOf('</div>', endIdx + 6) + 6;

const mainPreviewJSX = content.substring(startIdx, endIdx);

// 2. Find the modal preview to replace
const modalStartMarker = '{/* Receipt Content */}';
const mStartIdx = content.indexOf(modalStartMarker);

const modalEndMarker = '{/* Selected Footer */}';
const mEndIdx = content.indexOf(modalEndMarker);

if (mStartIdx !== -1 && mEndIdx !== -1 && startIdx !== -1 && endIdx !== -1) {
  // Add a nice wrapper for the modal so it flexes properly like before, if needed.
  // Actually, the mainPreviewJSX already starts with `<div className="w-full flex flex-col border-b border-black">`
  // Wait, let's wrap it in the same padding div that was there before.
  const wrapperStart = '<div className="p-8 flex-1 flex flex-col bg-white">\n';
  const wrapperEnd = '\n</div>\n';
  
  const before = content.substring(0, mStartIdx);
  const after = content.substring(mEndIdx);
  
  const newContent = before + modalStartMarker + '\n' + wrapperStart + mainPreviewJSX + wrapperEnd + after;
  fs.writeFileSync(file, newContent, 'utf8');
  console.log('Successfully copied main preview JSX to the modal preview.');
} else {
  console.log('Error finding markers!');
}
