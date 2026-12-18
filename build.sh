#!/bin/sh
# Builds posts/N.md -> blog/N/index.html, and the post list at blog/index.html.
# Usage: ./build.sh
set -e
cd "$(dirname "$0")"

list=""
for src in $(ls posts/*.md | sort -t/ -k2 -n -r); do
    n=$(basename "$src" .md)
    mkdir -p "blog/$n"
    pandoc "$src" --math-method=katex:https://cdn.jsdelivr.net/npm/katex@0.16.11/dist/ --template=blog/template.html -o "blog/$n/index.html"
    meta=$(pandoc "$src" --template=blog/list-item.txt -t html)
    list="$list        <li><a href=\"/blog/$n/\">$meta</li>
"
    echo "built blog/$n/index.html"
done

cat > blog/index.html <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blog</title>
    <link rel="icon" type="image/png" href="/favicon.png">
    <style>
        body {
            font-family: "Times New Roman", Times, serif;
        }
    </style>
</head>
<body>
    <a href="/">Back</a><br>
    <h1>Blog</h1>
    <ul>
$list    </ul>
</body>
</html>
EOF
echo "built blog/index.html"
