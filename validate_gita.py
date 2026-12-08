import json
import glob
import os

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

folder = "assets/verses"

total = 0
errors = 0

files = sorted(glob.glob(f"{folder}/chapter_*.json"))

print(f"Found {len(files)} chapter JSON files\n")

for file in files:
    filename = os.path.basename(file)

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

    # Separate introductions from numbered verses
    introductions = [
        item for item in data
        if isinstance(item, dict) and item.get("type") == "introduction"
    ]

    verses = [
        item for item in data
        if isinstance(item, dict) and item.get("type") != "introduction"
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

    # Get chapter numbers only from actual verses
    chapters = set(
        verse.get("chapter")
        for verse in verses
    )

    for chapter in chapters:

        if chapter not in EXPECTED:
            print(f"  ❌ Unexpected chapter number: {chapter}")
            errors += 1
            continue

        expected_count = EXPECTED[chapter]

        # Validate verse count
        if len(verses) != expected_count:
            print(
                f"  ❌ Chapter {chapter}: "
                f"expected {expected_count}, found {len(verses)}"
            )
            errors += 1
        else:
            print(
                f"  ✅ Chapter {chapter}: "
                f"verse count correct"
            )

        # Validate verse numbers
        verse_numbers = [
            verse.get("verse")
            for verse in verses
        ]

        expected_numbers = list(
            range(1, expected_count + 1)
        )

        if sorted(verse_numbers) != expected_numbers:
            print(
                f"  ❌ Chapter {chapter}: "
                f"missing or incorrect verse numbers"
            )
            errors += 1
        else:
            print(
                f"  ✅ Verse numbers "
                f"1-{expected_count} present"
            )

    total += len(verses)

print("\n----------------------------")
print(f"Total numbered verses: {total}")
print(f"Errors: {errors}")
print("----------------------------")

if total == 700 and errors == 0:
    print("🎉 SUCCESS: All 18 chapters and 700 verses are valid!")
else:
    print("❌ Validation failed. Please check the errors above.")