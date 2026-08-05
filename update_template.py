with open('os_frontend/src/pages/PrintSetting.jsx', 'r', encoding='utf-8') as f:
    lines = f.readlines()

start_idx = -1
end_idx = -1
for i, line in enumerate(lines):
    if '{/* 1. Header Section */}' in line and 'border-b border-black' in lines[i+1]:
        start_idx = i - 2
        break

if start_idx != -1:
    for i in range(start_idx, len(lines)):
        if '        ) : (' in lines[i] and 'className={`bg-[#ffffff] shadow-sm' in lines[i+2]:
            end_idx = i - 1
            break

if start_idx != -1 and end_idx != -1:
    glass_jsx = ''.join(lines[start_idx:end_idx+1])
    
    with open('os_frontend/src/pages/PrintTemplates.jsx', 'r', encoding='utf-8') as f:
        tpl_lines = f.readlines()
        
    tpl_start = -1
    tpl_end = -1
    for i, line in enumerate(tpl_lines):
        if 'export const Template1 = (' in line:
            for j in range(i, len(tpl_lines)):
                if '  return (' in tpl_lines[j]:
                    tpl_start = j
                    break
            break
            
    if tpl_start != -1:
        for j in range(tpl_start, len(tpl_lines)):
            if '  );' in tpl_lines[j]:
                tpl_end = j
                break
                
    if tpl_start != -1 and tpl_end != -1:
        new_tpl = tpl_lines[:tpl_start+1] + [glass_jsx] + tpl_lines[tpl_end:]
        with open('os_frontend/src/pages/PrintTemplates.jsx', 'w', encoding='utf-8') as f:
            f.writelines(new_tpl)
        print('Successfully replaced Template1 with Glass Template')
    else:
        print('Could not find Template1 boundaries')
else:
    print('Could not find Glass Template boundaries')
