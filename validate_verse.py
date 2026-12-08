import json
import glob

expected = {
    1:47, 2:72, 3:43, 4:42, 5:29, 6:47,
    7:30, 8:28, 9:34, 10:42, 11:55, 12:20,
    13:35, 14:27, 15:20, 16:24, 17:28, 18:78
}

actual = {}

for file in glob.glob("assets/verses/chapter_*.json"):
    with open(file, encoding="utf-8") as f:
        data = json.load(f)

    for v in data:
        key = (v.get("chapter"), v.get("verse"))
        actual.setdefault(key, []).append(file)

print("Expected combinations:", sum(expected.values()))
print("Actual objects:", sum(len(files) for files in actual.values()))
print("Unique combinations:", len(actual))

print("\nDuplicates:")
for key, files in sorted(actual.items()):
    if len(files) > 1:
        print(key, "->", files)

print("\nMissing verses:")

for chapter, count in expected.items():
    for verse in range(1, count + 1):
        if (chapter, verse) not in actual:
            print(f"Chapter {chapter}, Verse {verse}")
