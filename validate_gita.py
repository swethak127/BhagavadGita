import json
from pathlib import Path

EXPECTED = {
    1: 47,
    2: 72,
    3: 43,
    4: 42,
    5: 29,
    6: 47,
    7: 30,
    8: 28,
    9: 34,
    10: 42,
    11: 55,
    12: 20,
    13: 34,
    14: 27,
    15: 20,
    16: 24,
    17: 28,
    18: 78,
}

folder = Path(__file__).resolve().parent / "assets" / "verses"

total = 0
errors = 0

expected_files = {
    f"chapter_{chapter}.json": chapter for chapter in EXPECTED
}
files = {path.name: path for path in folder.glob("chapter_*.json")}

for filename in sorted(expected_files.keys() - files.keys()):
    print(f"❌ Missing chapter file: {filename}")
    errors += 1

for filename in sorted(files.keys() - expected_files.keys()):
    print(f"❌ Unexpected chapter file: {filename}")
    errors += 1

print(f"Found {len(files)} chapter JSON files\n")

for filename, chapter in expected_files.items():
    if filename not in files:
        continue

    file = files[filename]

    try:
        with open(file, encoding="utf-8") as f:
            data = json.load(f)
    except Exception as e:
        print(f"❌ {filename}: Invalid JSON - {e}")
        errors += 1
        continue

    if not isinstance(data, list):
        print(f"❌ {filename}: Expected a JSON array")
        errors += 1
        continue

    if any(not isinstance(item, dict) for item in data):
        print(f"❌ {filename}: Every entry must be a JSON object")
        errors += 1
        continue

    # Separate introductions from numbered verses
    introductions = [
        item for item in data
        if item.get("type") == "introduction"
    ]

    verses = [
        item for item in data
        if item.get("type") != "introduction"
    ]

    print(f"{filename}: {len(verses)} verses", end="")

    if introductions:
        print(f" + {len(introductions)} introduction")
    else:
        print()

    # Validate introductions
    if len(introductions) > 1:
        print(f"  ❌ More than one introduction found")
        errors += 1

    for intro in introductions:
        required_fields = [
            "speaker",
            "sanskrit",
            "transliteration",
            "translation",
        ]

        missing_fields = [
            field for field in required_fields
            if not intro.get(field)
        ]

        if missing_fields:
            print(
                f"  ❌ Introduction missing fields: "
                f"{', '.join(missing_fields)}"
            )
            errors += 1
        else:
            print("  ✅ Introduction data valid")

    if any(type(verse.get("chapter")) is not int or
           verse["chapter"] != chapter for verse in verses):
        print(f"  ❌ {filename}: Expected chapter number {chapter} on every verse")
        errors += 1

    expected_count = EXPECTED[chapter]
    if len(verses) != expected_count:
        print(f"  ❌ {filename}: Expected {expected_count} verses, found {len(verses)}")
        errors += 1

    verse_numbers = [verse.get("verse") for verse in verses]
    expected_numbers = list(range(1, expected_count + 1))
    if (any(type(number) is not int for number in verse_numbers)
            or sorted(verse_numbers) != expected_numbers):
        print(f"  ❌ {filename}: Expected verse numbers 1–{expected_count}, once each")
        errors += 1

    total += len(verses)

print("\n----------------------------")
print(f"Total numbered verses: {total}")
print(f"Errors: {errors}")
print("----------------------------")

if total == 700 and errors == 0:
    print("🎉 SUCCESS: All 18 chapters and 700 verses are valid!")
else:
    print("❌ Validation failed. Please check the errors above.")
    raise SystemExit(1)