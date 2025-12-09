import os

def fix_file(filepath):
    with open(filepath, 'r') as f:
        content = f.read()
    
    if 'package:shadcn_flutter/shadcn_flutter.dart' not in content:
        return

    lines = content.splitlines()
    new_lines = []
    import_fixed = False
    
    for line in lines:
        if "import 'package:flutter/material.dart';" in line or 'import "package:flutter/material.dart";' in line:
            new_lines.append("import 'package:flutter/material.dart' hide Scaffold, AppBar, IconButton, Card, Button, TextField, Checkbox, Switch, Colors;")
            new_lines.append("import 'package:flutter/material.dart' as material;")
            import_fixed = True
        elif "import 'package:flutter/material.dart' hide Theme;" in line:
             new_lines.append("import 'package:flutter/material.dart' hide Theme, Scaffold, AppBar, IconButton, Card, Button, TextField, Checkbox, Switch, Colors;")
             new_lines.append("import 'package:flutter/material.dart' as material;")
             import_fixed = True
        else:
            new_lines.append(line)
            
    if not import_fixed:
        return # Already fixed or different

    new_content = '\n'.join(new_lines)
    
    import re
    new_content = re.sub(r'(?<!material\.)Colors\.', 'material.Colors.', new_content)
    
    with open(filepath, 'w') as f:
        f.write(new_content)
    print(f"Fixed {filepath}")

for root, dirs, files in os.walk('lib'):
    for file in files:
        if file.endswith('.dart'):
            fix_file(os.path.join(root, file))
