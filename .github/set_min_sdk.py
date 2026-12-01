import os
import re

patterns = [
    (r'(minSdk(?:Version)?\s*(?:=|\s))\s*flutter\.minSdkVersion', r'\g<1>23'),
    (r'(minSdk(?:Version)?\s*(?:=|\s))\s*\d+', r'\g<1>23'),
    (r'(flutter\.minSdkVersion\s*=)\s*\d+', r'\g<1>23'),
]

for root, _, files in os.walk('android'):
    for name in files:
        path = os.path.join(root, name)
        try:
            with open(path, 'r', encoding='utf-8') as f:
                content = f.read()
        except Exception:
            continue

        updated = content
        for pat, rep in patterns:
            updated = re.sub(pat, rep, updated)

        if updated != content:
            with open(path, 'w', encoding='utf-8') as f:
                f.write(updated)
            print('Updated:', path)

for target in [
    'android/app/build.gradle',
    'android/app/build.gradle.kts',
    'android/local.properties',
    'android/gradle.properties',
]:
    if os.path.exists(target):
        print('=== ' + target + ' ===')
        with open(target, 'r', encoding='utf-8') as f:
            for line in f:
                lower = line.lower()
                if 'sdk' in lower or 'minsdk' in lower or 'compile' in lower or 'target' in lower:
                    print(' ', line.strip())
