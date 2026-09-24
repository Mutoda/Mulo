import sys, os, re

brand = os.environ.get('VITE_BRAND', 'mulo')

if brand == 'nova':
    title = 'Nova — Compare Insurance, Get Paid'
    description = 'Compare insurance from top providers and earn cashback every time. Fully digital, no obligation.'
    og_image = 'https://d24zjhyomjye6z.cloudfront.net/nova-og-image.png'
    og_url = 'https://d24zjhyomjye6z.cloudfront.net'
    theme_color = '#164752'
    apple_title = 'Nova'
else:
    sys.exit(0)

with open('dist/index.html') as f:
    html = f.read()

html = re.sub(r'<title>.*?</title>', f'<title>{title}</title>', html)
html = re.sub(r'(name="theme-color" content=")[^"]*"', rf'\1{theme_color}"', html)
html = re.sub(r'(name="apple-mobile-web-app-title" content=")[^"]*"', rf'\1{apple_title}"', html)
html = re.sub(r'(name="description" content=")[^"]*"', rf'\1{description}"', html)
html = re.sub(r'(property="og:title" content=")[^"]*"', rf'\1{title}"', html)
html = re.sub(r'(property="og:description" content=")[^"]*"', rf'\1{description}"', html)
html = re.sub(r'(property="og:image" content=")[^"]*"', rf'\1{og_image}"', html)
html = re.sub(r'(property="og:url" content=")[^"]*"', rf'\1{og_url}"', html)

with open('dist/index.html', 'w') as f:
    f.write(html)

print(f"Patched dist/index.html for brand: {brand}")
