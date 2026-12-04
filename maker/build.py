"""Build _site/index.html: the theme maker page with every file in themes/ embedded as a preset.
The Pages workflow runs this on every push to main. To try it locally:  python3 maker/build.py"""
import glob, json, os, sys

root = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
presets = {}
for p in sorted(glob.glob(root + '/themes/*.json')):
    with open(p, encoding='utf-8') as f:
        presets[os.path.basename(p)[:-5]] = json.load(f)

with open(root + '/maker/index.src.html', encoding='utf-8') as f:
    src = f.read()
if '/*PRESETS*/{}' not in src:
    sys.exit('placeholder /*PRESETS*/{} not found in maker/index.src.html')

# "<" is escaped so a string like "</script>" inside a theme cannot end the script block
data = json.dumps(presets).replace('<', '\\u003c')
os.makedirs(root + '/_site', exist_ok=True)
with open(root + '/_site/index.html', 'w', encoding='utf-8') as f:
    f.write(src.replace('/*PRESETS*/{}', data))
print('built _site/index.html with', ', '.join(presets))
