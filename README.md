# serialif
api for color.serialif.com site for get requested color, complementary color, grayscale, and corresponding text color in different formats.
# Example
```nim
import asyncdispatch, serialif, json, strutils
let data = waitFor get_color_by_name("collor")
echo data
```

# Launch (your script)
```
nim c -d:ssl -r  your_app.nim
```
