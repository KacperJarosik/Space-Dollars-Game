# Gra mobilna by EEIA Arts
### Członkowie zespołu
1) Sara Tkaczyk
2) Kacper Jarosik
3) Jakub Jaworski
4) Jakub Wiślicki

## **Kacper Jarosik**
Role:
1) Game Developer/Programmer
2) Level/Mechanics Designer
## Wykonane prace:
Rozmieszczenie komponentów i stworzenie skryptów niezbędnych do działania gry
### 1) ✅ Stworzenie pierwszego prototypu gry
[Pierwszy prototyp gry](https://github.com/KacperJarosik/GRA-TEMP)
### 2) ✅ Stworzenie scen i mechaniki w postaci interaktywnych placeholderów:
- Główny Ekran klikera `main_scene.tscn`
- Zakładka Credits `credits.tscn`
- Sklep - ulepszenia ogólne `common.tscn`
- Sklep - Boosty `boosts_scene.tscn`
- Sklep - click upgrades `click.tscn`
### 3) ✅ Opracowanie skryptów globalnych
- audio `audio_manager.gd`

Odpowiada za ciągłe odtwarzanie zapętlonej muzyki oraz odgłosów interakcji niezależnie od zmienianej sceny (pozwala uniknąć efektu urwanego dźwięku przy przejściu między zakładkami w sklepie, czy menu)
- mechanika gry `game_manager.gd`

Odpowiada za logikę gry. Zapisuje i wczytuje dane o stanie rozgrywki przy ponownym uuchomieniu. Inicjalizuje dane początkowe dla nowej gry. Oblicza przypływ gotówki passywny i po przez kliknięcie. Zarzadza czasem boostu zarabiania. Przechowuje informacje o ulepszeniach i stanie konta. Zarządza bezpiecznym zamknięciem gry bez utraty postępów.
### 4) ✅ Opracowanie skryptów dla scen
- `main_menu.gd`

Przekierowuje na odpowiednie sceny z zachowaniem odpowiedniej logigi: nowa gra, kontynuj grę, płatności, zamknij grę. Wyświetla animację i wydaje odgłos naciśniętych przycisków
- `main_scene.gd`

Logika wyświetlania bierzącego stanu portfela i wartości DPS. Przekierowanie do menu i sklepu. Obsługa klikania obiektu. Obsługuje matematyczne wyliczenia wzrostu cen ulepszeń.
- `passive_scene.gd`

Obsługuje przejście do menu, ekranu gry i pomiędzy 3 zakładkami sklepu (blokada z przejściem na aktualną zakładkę). Obsługa zakupu ulepszeń: pokazuje co da ulepszenie i na bierząco aktualizuje jego cenę. Uniemożliwia zakup bez odpowiedniej ilości środków. Na bierząco wyświetla i aktualizuje stan portfela gracza. Przekazuje informacje o zakupie ulepszeń do głównego skryptu gry.
- `click_scene.gd`

Obsługuje przejście do menu, ekranu gry i pomiędzy 3 zakładkami sklepu (blokada z przejściem na aktualną zakładkę). Obsługa zakupu ulepszeń: pokazuje co da ulepszenie i na bierząco aktualizuje jego cenę. Uniemożliwia zakup bez odpowiedniej ilości środków. Na bierząco wyświetla i aktualizuje stan portfela gracza. Przekazuje informacje o zakupie ulepszeń do głównego skryptu gry. Dodatkowo blokuje interakcję z zakupionym jednorazowym ulepszeniem.
- `boosts_scene.gd`

Obsługuje przejście do menu, ekranu gry i pomiędzy 3 zakładkami sklepu (blokada z przejściem na aktualną zakładkę). Obsługa zakupu ulepszeń: pokazuje co da ulepszenie i na bierząco aktualizuje jego cenę. Uniemożliwia zakup bez odpowiedniej ilości środków. Na bierząco wyświetla i aktualizuje stan portfela gracza. Przekazuje informacje o zakupie ulepszeń do głównego skryptu gry. Dodatkowo blokuje zakup aktywnego ulepszenia. Ponowny zakup jest możliwy gdy efekt boosta przestanie działać.
### 5) ✅ Zaprojektowanie rozmieszczenia elemantów na ekranie gry
### 6) ✅ Funkcje pomocnicze
Funkcja do zawijania dużych wartości
```python
func format_number(value: float) -> String:
	var suffixes = ["", "k", "M", "B", "T", "Qa", "Qi", "Sx", "Sp", "Oc", "No", "Dc"]
	var suffix_index = 0
	while value >= 1000.0 and suffix_index < suffixes.size() - 1:
		value /= 1000.0
		suffix_index += 1
	# Jeśli liczba jest mała (bez suffixu), pokazujemy jedno miejsce po przecinku
	if suffix_index == 0:
		return str(snapped(value, 0.1))
	# Dla dużych liczb (z literkami) pokazujemy dwa miejsca po przecinku (np. 1.25M)
	return str(snapped(value, 0.01)) + suffixes[suffix_index]
```
