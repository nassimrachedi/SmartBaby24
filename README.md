<div align="center">

# SmartBaby24

**The first open version of SmartBaby, a mobile app project for monitoring infants' health, built for families in Algeria.**

[What's inside](#whats-in-this-repository) · [Getting started](#getting-started) · [Roadmap](#roadmap) · [Contributing](#contributing)

</div>

> [!NOTE]
> This repository contains only the **early version of the app's account screens** (March 2024).
> It does not measure, display or monitor any vital sign.
> SmartBaby as a whole is a research prototype, not a certified medical device.

<details>
<summary>🇫🇷 <b>En bref (français)</b></summary>

**SmartBaby24** est la première version ouverte de SmartBaby, un projet d'application de suivi de la santé des nourrissons pensé pour les familles en Algérie.
Ce dépôt contient uniquement les premiers écrans de l'application, réalisés en mars 2024 : accueil, création de compte, connexion et choix du rôle (parent ou médecin).
Il ne mesure ni n'affiche aucun signe vital.

</details>

<details>
<summary>🇩🇿 <b>باختصار (العربية)</b></summary>

<div dir="rtl">

**SmartBaby24** هي النسخة المفتوحة الأولى من SmartBaby، وهو مشروع تطبيق لمتابعة صحة الرضع موجه للعائلات في الجزائر.
يحتوي هذا المستودع على النسخة الأولى من التطبيق فقط: شاشات الترحيب وإنشاء الحساب وتسجيل الدخول.
لا يقيس ولا يعرض أي علامة حيوية.

</div>
</details>

## About SmartBaby

Newborns cannot tell anyone when something is wrong.
SmartBaby aims to help babies get care sooner and to give their parents peace of mind:
parents follow their baby's vital signs (heart rate, blood oxygen and temperature) and are alerted early,
with a system that is affordable, needs no subscription, and is available in Arabic, French and English.

### Why it matters

- The first month of life is the most fragile: 2.3 million babies died in their first month in 2024 ([UNICEF](https://data.unicef.org/topic/child-survival/neonatal-mortality/)).
- In Algeria, the neonatal mortality rate was 15 per 1,000 live births in 2023, above the regional average ([World Bank](https://thedocs.worldbank.org/en/doc/3b3b64984ba60cd3a0cafa5bef00f3b0-0140012025/original/Algeria.pdf)).
- Existing baby monitors are expensive, often require a subscription paid with an international bank card, and are rarely available in Algeria or in Arabic.

The project started in 2024 as our bachelor's final-year project (Licence ISIL) at USTHB in Algiers.

The full project, which is not published here, pairs the app with a connected bracelet.
This repository opens its first building block: the account flow of the mobile app.

## What's in this repository

| Feature | Status |
|---|---|
| Animated splash screen and onboarding (liquid swipe) | Implemented |
| Welcome screen | Implemented |
| Sign up with email and password (Firebase Authentication) | Implemented |
| Log in | Screen only, not connected yet |
| Role selection: parent or doctor | Screen only (both choices open the login screen) |
| Password recovery by email or phone, with an OTP screen | Screens only, not connected yet |
| Light and dark themes, following the system setting | Implemented |
| Home screen after sign-in | Placeholder |

### Project structure

```
lib/
├── main.dart                 # App entry point
├── constant/                 # Older constants, still used by the login screen
└── source/
    ├── constant/             # Colors, sizes, texts and image paths
    ├── foncionalites/        # Features: authentication screens and controllers, dashboard placeholder
    ├── model/                # Onboarding model
    ├── outils/Theme/         # Light and dark themes
    └── repository/           # Firebase Authentication repository
packages/auth_repository/     # Empty package skeleton, not used yet
```

## Getting started

### Prerequisites

- The Flutter SDK (the project targets Dart 3.3 or later)
- Your own Firebase project

### Run the app

```bash
git clone https://github.com/nassimrachedi/SmartBaby24.git
cd SmartBaby24
flutter pub get

# Connect the app to YOUR Firebase project (this generates lib/firebase_options.dart)
dart pub global activate flutterfire_cli
flutterfire configure

flutter run
```

In the Firebase console, enable **Authentication → Email/Password**.

> [!IMPORTANT]
> The Firebase configuration files are not part of this repository and are listed in `.gitignore`.
> Never commit them, or any other key or password.

### Known limitations

- The Firebase packages (`firebase_core` 1.x, `firebase_auth` 3.x) are old versions and may need updating to build with a recent Flutter version.
- Some widgets still use text styles deprecated in recent Flutter versions, such as `headline3` and `bodyText1`.

## Roadmap

- [ ] Update Flutter and Firebase dependencies
- [ ] Connect log in, role selection and password recovery
- [ ] Merge `lib/constant/` into `lib/source/constant/`
- [ ] Translations: Arabic, French and English
- [ ] Tests and continuous integration

## Contributing

Contributions are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Security

Please report vulnerabilities privately as described in [SECURITY.md](SECURITY.md), never in a public issue.

## Authors

- **Nassim Rachedi**, maintainer ([@nassimrachedi](https://github.com/nassimrachedi))
- **Kahina Hocine**, co-author

Developed as part of our bachelor's thesis at the Faculty of Computer Science of USTHB (Algiers), supervised by Mr. Atif Karim.

## License

Released under the [MIT License](LICENSE).
