# numberinbox_phone

Phone number rules and the country picker shared by the NumberInbox mail and chat apps.
Numbers are checked with `dlibphonenumber`. A number without a country code is never guessed: the user picks the country.

```bash
flutter pub get
flutter test
flutter analyze
```

Licensed under AGPL-3.0; see `LICENSE`.
