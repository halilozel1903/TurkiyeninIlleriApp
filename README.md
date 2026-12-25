# Provinces of Türkiye

[![CI](https://github.com/halilozel1903/TurkiyeninIlleriApp/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/TurkiyeninIlleriApp/actions/workflows/ci.yml)

*Türkiye'nin İlleri*: an iOS app about the 81 provinces of Türkiye, written in SwiftUI.

| Provinces | A province | Quiz |
| :---: | :---: | :---: |
| <img src="docs/screenshots/provinces.png" width="220" alt="Provinces"> | <img src="docs/screenshots/province.png" width="220" alt="A province"> | <img src="docs/screenshots/quiz.png" width="220" alt="Quiz"> |

## Features

- **Provinces**: all 81, with search by name or plate number and a filter by region. Searching works without the Turkish letters: "sanliurfa" finds Şanlıurfa.
- **Details**: what the province is known for, its region, population, area, altitude, area code and districts.
- **Weather**: the weather now and for the next three days, from [Open-Meteo](https://open-meteo.com). No key is needed.
- **Quiz**: ten questions about plate numbers and regions, made from the same data. Every round is different.

## How it works

| File | |
| :--- | :--- |
| `provinces.json`, `Province.swift` | The data and the search |
| `Forecast.swift` | Reads the weather with `URLSession` and `Decodable` |
| `Quiz.swift` | Makes the questions and counts the score. Has no user interface |
| `ProvinceList`, `ProvinceDetail`, `QuizView` | The screens |

There are no dependencies.

## Requirements

- iOS 17 or later
- Xcode 27, Swift 6

Open `TurkiyeninIlleri.xcodeproj` and run it.

## Data

The facts come from [turkiye-api](https://github.com/ubeydeozdmr/turkiye-api) by Ubeyde Emir Özdemir ([MIT](https://github.com/ubeydeozdmr/turkiye-api/blob/main/LICENSE)), which collects them from TÜİK and other public sources. The regions of three provinces are corrected here.

## License

[MIT](LICENSE)
