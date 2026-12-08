#!/bin/sh
# Wrap game.html into a full standalone index.html for GitHub Pages
cd "$(dirname "$0")"
{ printf '<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n<meta name="theme-color" content="#ede5d8">\n'
  sed -n '1,/^<style>/p' game.html | sed '$d'
  sed -n '/^<style>/,/^<\/style>/p' game.html
  printf '</head>\n<body>\n'
  sed -n '/^<\/style>/,$p' game.html | sed '1d'
  printf '</body>\n</html>\n'; } > index.html
