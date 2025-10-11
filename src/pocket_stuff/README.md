# Pocket Stuff

Egy Flutter alapú mobilalkalmazás különböző hasznos eszközökkel egy helyen.

## Funkciók

Az alkalmazás jelenleg a következő eszközöket tartalmazza (fejlesztés alatt):

- 📱 **Számológép** - Alapvető matematikai műveletek
- ⏱️ **Időzítő** - Visszaszámláló és stopperóra
- 📝 **Jegyzetek** - Gyors jegyzetelés
- 📷 **QR kód** - QR kód generálás és olvasás
- 🎨 **Színválasztó** - Színek kiválasztása és konvertálása
- 💱 **Valuta** - Valutaárfolyam kalkulátor
- 📏 **Mértékegység** - Különböző mértékegységek konvertálása
- ⚙️ **Beállítások** - Alkalmazás testreszabása

## Fejlesztési környezet

### Előfeltételek

- Flutter SDK
- Dart SDK
- Android Studio vagy VS Code Flutter bővítménnyel

### Telepítés és futtatás

1. Klónozd le a repót
2. Navigálj a `pocket_stuff` mappába
3. Telepítsd a függőségeket:
   ```bash
   flutter pub get
   ```
4. Futtasd az alkalmazást:
   ```bash
   flutter run
   ```

### VS Code használata

Az alkalmazás VS Code-ban is futtatható:
- Nyisd meg a projektet VS Code-ban
- Nyomd meg `Ctrl+Shift+P` és válaszd ki a "Tasks: Run Task" opciót
- Válaszd ki a "Flutter Run" taskot

## Projekt struktúra

- `lib/main.dart` - Az alkalmazás belépési pontja és főmenüje
- `android/` - Android platform specifikus fájlok
- `ios/` - iOS platform specifikus fájlok
- `test/` - Unit és widget tesztek

## Hozzájárulás

Szívesen fogadunk hozzájárulásokat! Kérjük, nyiss egy issue-t mielőtt nagyobb változtatásokat eszközölnél.

## Licenc

Ez a projekt MIT licenc alatt áll.
