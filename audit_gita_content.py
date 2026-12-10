"""Read-only audit of bundled Bhagavad Gita content (Python 3.8+)."""
import argparse
import json
from pathlib import Path

COUNTS = (47, 72, 43, 42, 29, 47, 30, 28, 34, 42, 55, 20, 34, 27, 20, 24, 28, 78)
TEXT = ('sanskrit', 'transliteration', 'translation', 'commentary', 'simpleMeaning',
        'lifeLesson', 'modernExample', 'reflection', 'meditation')
STORY = ('storyTitle', 'story', 'storyLesson')
LANGUAGES = ('te', 'hi', 'sa')


def populated(value):
    if isinstance(value, str):
        return bool(value.strip())
    if isinstance(value, dict):
        return bool(value) and all(isinstance(v, str) and v.strip() for v in value.values())
    if isinstance(value, list):
        return bool(value) and all(isinstance(v, str) and v.strip() for v in value)
    return False


def valid_field(field, value):
    kind = dict if field == 'wordMeaning' else list if field == 'keywords' else str
    return isinstance(value, kind) and populated(value)


def audit(root):
    errors, gaps, rows = [], [], []
    fields = TEXT + ('wordMeaning', 'keywords')
    for chapter, expected in enumerate(COUNTS, 1):
        path = root / 'assets' / 'verses' / f'chapter_{chapter}.json'
        row = dict(chapter=chapter, expected=expected, verses=0, stories=0,
                   explanations=0, translations={lang: 0 for lang in LANGUAGES},
                   localized_sections={lang: 0 for lang in LANGUAGES})
        rows.append(row)
        try:
            data = json.loads(path.read_text(encoding='utf-8'))
            if not isinstance(data, list):
                raise ValueError('expected a JSON list')
        except (OSError, ValueError) as exc:
            errors.append(f'{path.name}: {exc}')
            continue
        seen = set()
        for item in data:
            if not isinstance(item, dict):
                errors.append(f'{path.name}: non-object entry')
                continue
            if item.get('type') == 'introduction':
                continue
            number = item.get('verse')
            if (type(number) is not int or not 1 <= number <= expected
                    or type(item.get('chapter')) is not int or item['chapter'] != chapter):
                errors.append(f'{path.name}: invalid chapter/verse {item.get("chapter")}:{number}')
                continue
            ref = f'{chapter}.{number}'
            if number in seen:
                errors.append(f'{ref}: duplicate verse')
                continue
            seen.add(number)
            row['verses'] += 1
            for field in fields:
                if not valid_field(field, item.get(field)):
                    errors.append(f'{ref}: missing or invalid {field}')
            for field in STORY + ('explanation',):
                if not valid_field(field, item.get(field)):
                    gaps.append(f'{ref}: {field}')
            row['stories'] += int(all(valid_field(f, item.get(f)) for f in STORY))
            row['explanations'] += int(valid_field('explanation', item.get('explanation')))
            translations = item.get('translations', {})
            if not isinstance(translations, dict):
                errors.append(f'{ref}: translations must be an object')
                translations = {}
            for lang in LANGUAGES:
                localized = translations.get(lang, {})
                if not isinstance(localized, dict):
                    errors.append(f'{ref}: {lang} translation must be an object')
                    localized = {}
                row['translations'][lang] += int(valid_field('translation', localized.get('translation')))
                applicable = [f for f in fields + STORY + ('explanation',)
                              if f not in ('sanskrit', 'transliteration') and valid_field(f, item.get(f))]
                missing = [f for f in applicable if not valid_field(f, localized.get(f))]
                if missing:
                    gaps.append(f'{ref}: {lang} missing {", ".join(missing)}')
                else:
                    row['localized_sections'][lang] += 1
        for number in sorted(set(range(1, expected + 1)) - seen):
            errors.append(f'{chapter}.{number}: missing verse')
    return dict(chapters=rows, errors=errors, gaps=gaps)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, default=Path(__file__).resolve().parent)
    parser.add_argument('--json', type=Path, help='Optional detailed JSON report path')
    parser.add_argument('--details', action='store_true', help='Print all content gaps')
    parser.add_argument('--strict', action='store_true', help='Fail on optional content gaps too')
    args = parser.parse_args()
    report = audit(args.root)
    print(' Ch | Verses | Stories | Explain | Telugu | Hindi | Sanskrit')
    for r in report['chapters']:
        print(f"{r['chapter']:3} | {r['verses']:3}/{r['expected']:<3} | {r['stories']:7} | "
              f"{r['explanations']:7} | " + ' | '.join(f"{r['translations'][l]:6}" for l in LANGUAGES))
    rows = report['chapters']
    print(f"Total verses: {sum(r['verses'] for r in rows)}/{sum(COUNTS)}")
    for key in ('stories', 'explanations'):
        print(f"{key.title()}: {sum(r[key] for r in rows)}/{sum(COUNTS)}")
    for lang in LANGUAGES:
        print(f"{lang}: {sum(r['translations'][lang] for r in rows)} verse translations; "
              f"{sum(r['localized_sections'][lang] for r in rows)} verses with all applicable sections localized")
    print(f"Structural/core errors: {len(report['errors'])}; optional gap entries: {len(report['gaps'])}")
    for error in report['errors']:
        print('ERROR:', error)
    if args.details:
        for gap in report['gaps']:
            print('GAP:', gap)
    if args.json:
        args.json.write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    return int(bool(report['errors'] or (args.strict and report['gaps'])))


if __name__ == '__main__':
    raise SystemExit(main())
