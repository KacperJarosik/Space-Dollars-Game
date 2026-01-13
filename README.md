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
## **Sara Tkaczyk**
Role:
1) Game Designer
2) Graphic Designer/Concept Artist
3) Great Mathematician

## Wykonane prace:
### 1. Zaprojektowanie warstwy wizualnej gry / graphical guide.
<img width="270" height="585" alt="obraz" src="https://github.com/user-attachments/assets/8b105bfd-3236-436a-b8f6-cc29980b557a" />
<img width="270" height="585" alt="obraz" src="https://github.com/user-attachments/assets/e19b5d08-a777-4b85-bb84-f20cdec055ac" />
<img width="270" height="585" alt="obraz" src="https://github.com/user-attachments/assets/a7d50589-ef67-41f1-8fba-947b20aaa994" />
<img width="270" height="585" alt="obraz" src="https://github.com/user-attachments/assets/66559311-dac7-45e5-8bb2-478a01fa9910" />
<img width="270" height="585" alt="obraz" src="https://github.com/user-attachments/assets/77f83c37-7c4f-4562-92b0-52965f114d13" />
<img width="270" height="585" alt="obraz" src="https://github.com/user-attachments/assets/5f3557b8-c0fb-4eef-b825-0e81363f9bee" />
<img width="270" height="585" alt="obraz" src="https://github.com/user-attachments/assets/9260cb05-1b5d-412f-866a-012f3e91fe10" />

### 2. Przygotowanie i dostosowanie/stworzenie assetów i motywów przycisków.
Własne:
- kot kosmita
- przycisk oglądania reklam

Przygotowane i dostosowanie:
- ikony obiektów w sklepie
- background i background_frenzy
- wszystkie inne ikonki oprócz logo gry

Stworzone motywy przycisków:
- button_themes.tres
- diamond_button.tres

### 3. Współtworzenie symulacji stanu gry.

Wypracowane "nastawy":

https://tulodz-my.sharepoint.com/:x:/g/personal/244481_edu_p_lodz_pl/IQC416VDQv2jQ58TenMyN7PRAZIZPU1M7I-fMjKxK7f8nv8?e=d83LLK

### 4. Współtworzenie koncepcji gry. 
### 5. Współtworzenie dokumentu opisującego mechaniki/system monetyzacji do zaimplementowania w grze.

### 5. Stworzenie shadera wykonywanego przy klikaniu.

```
shader_type canvas_item;

uniform float wave_count : hint_range(1.0, 20.0) = 5.0;
uniform float speed : hint_range(0.0, 10.0) = 2.0;
uniform float height : hint_range(0.0, 0.05) = 0.002;

uniform vec2 ripple_center = vec2(0.5, 0.5);
uniform float ripple_time = -1.0;
uniform float duration = 0.1;

void fragment() {
	vec2 uv = UV;
	if (ripple_time >= 0.0) {
		float t = TIME - ripple_time;
		if (t < duration) {
			vec2 dir = uv - ripple_center;
			float dist = length(dir);
			float wave = cos(dist * wave_count - t * speed);
			float attenuation = 1.0 - (t / duration);
			uv += normalize(dir) * wave * height * attenuation;
		}
	}
	COLOR = texture(TEXTURE, uv);
}
```

### 6. Zaimplementownie wyglądu scen.

Main_Menu
Main_Scene

### 7. Poprawa wyglądu zamplementowanych scen.

common.tscn
boosts_scene.tscn
click.tscn

### 8. Testowanie aplikacji i poprawa błędów.
m.in.
Poprawa wyświetlania się przycisków w sklpie (disabled, kiedy nie można kupić)

Skorygowanie oblicznia kosztów obiektów w sklepie, aby odpowiadały symulacji

Dostosowywanie shadera pod urządzenia mobilne (inny wyglad na pc, inny na smartfonie)

### Source grafik:
- https://www.svgrepo.com/
- https://joffreybvn.itch.io/planets-pack1
- https://falkisdreadnour.itch.io/pixelated-planetsinclude-2k-and-4k-hd
- https://talhagulbahar.itch.io/clouds-and-backgrounds

## **Jakub Jaworski**
Role:
1) Game Developer/Programmer
2) Level/Mechanics Designer
## Wykonane prace:
### 1) Współtworzenie konceptu gry

### 2) Stworzenie Scen
- Menu Aplikacji `main_menu.tscn` `main_menu.gd`
pierwotne utworzenie

- Ad Menager Aplikacji `ad_menager.tscn` `ad_menager.gd`
element aplikacji odpowiedzialny za zarządzanie reklamami

### 3) Rozszerzenie Funkcjonalności Scen
- Ekran Główny Aplikacji `main_scene.tscn` `main_scene.gd`
poprawienie kodu
dodanie możliwości odtwarzania reklam

- Sklep - Common Upgrades `common.tscn` `passive_scene.gd`
- Sklep - Boosts 		  `boosts_scene.tscn` `boosts_scene.gd`
- Sklep - Click  Upgrades `click.tscn` `click_scene.gd`
poprawienie kodu
dodanie możliwości przejścia do sceny Credits
poprawnienie sposobu aktualiacji stanu sceny
  
- Sklep - Credits `credits.tscn` `credits.gd`
zaimplementowanie całości
skelp umożliwiający zakup waluty wirtualnej, zawieraja podstawowe funkcjonalności sklapu jaki implementaję pluginu GodotGooglePlayBilling

### 4) Implamentacja Wizualna Scen
- Sklep - Credits `credits.tscn`

<img width="270" height="585" alt="image" src="https://github.com/user-attachments/assets/fa2078b3-68c1-42c9-b110-aa0dcebc3bad" />


### 5) Stworzenie Skryptów Globalnych
- game manager `game_manager.gd`
główny element Aplikacji, odpowiadający za zarządzanie stanem rozgrywki, wczytywanie, zapisywanie, przychód, zawartość sklepu

- utils `utils.gd`
miejsce na powszechnie wykorzystywane funkcję

### 6) Rozszerzenie Funkcjonalności Skryptów Globalnych
- audio `audio_manager.gd`


### 7) Dodanie / Implementacja pluginów
- AdmobPlugin `plugins/AdmobPlugin`

- GodotGooglePlayBilling `plugins/GodotGooglePlayBilling`

### 8) Wygenerowanie Klucza Aplikacji
- key/eeia_arts.keystore

### 9) Wygenerowanie Obrazu Aplikacji
- build/pgianup2025.space_dolars.build.aab

### 10) Stworzenie Linku z Privacy Policy
- [privacy policy](https://parsley026.github.io/space_dollars_privacy_policy/privacy_policy)

### 11) Dodanie Materaiałów do Sklepu
- store/*

## **Jakub Wiślicki**
Role:
1) Lead Game Ethics Designer
2) "Great mathematician" (economy and monetization designer)

## Wykonane prace:
### 1. Stworzenie pierwszej koncepcji gry oraz współtworzenie koncepcji w trakcie prac.
Pierwotna koncepcja gry (mockup) powstał w oprogramowaniu Figma. Celem było zakreślenie koncepcji rozgrywki oraz zwizualizowanie układu UI. Projekt od tego czasu przeszedł ewolucję.

### 2. Opiniodawstwo względem koncepcji wizualnej gry. 
Projekt wizualny przejęła ode mnie Sara Tkaczyk, która następnie dokonała znaczących popraw, jednocześnie posilając się moimi opiniami.

### 3. Przygotowanie ikony oraz baneru aplikacji.
#### Ikona
<img width="435" height="460" alt="obraz" src="https://github.com/user-attachments/assets/62032ac0-a087-4f73-add4-2fe74a4660f5" />

#### Baner
<img width="1024" height="500" alt="baner" src="https://github.com/user-attachments/assets/8bd5d785-fc74-418c-aac9-4b573af53bdb" />

### 4. Stworzenie ścieżki muzycznej do gry.
#### [1. Space Dolars OST - Main Theme](https://soundcloud.com/jakub-wi-licki/space-dolars-ost-main-theme)
Jest to prosty utwór wykonany przy pomocy DAW'a [Bandlab](https://www.bandlab.com). Sam utwór dostępny jest na serwisie Soundcloud.

### 5. Opracowanie, przygotowanie oraz przeprowadzenie symulacji stanu gry.
Symulacja gry pozwoliła na oszacowanie czasu gry, tempa przyrostu oraz czasu oczekiwania na optymalne ulepszenie. W celu osiągnięcia rozgrywki początkowo dynamicznej, a w późniejszych etapach wolniejszej (co miało pozytywnie wpłynąć na zakup w sklepie) początkowo dane w symulacji zostały zapożyczone z bliźniaczej gry Cookie Clicker, a wraz z kolejnymi wynikami zostały przekształcone w celu osiągnięcia zadowalających zespół efektów.

Wypracowane "nastawy":
https://tulodz-my.sharepoint.com/:x:/g/personal/244481_edu_p_lodz_pl/IQC416VDQv2jQ58TenMyN7PRAZIZPU1M7I-fMjKxK7f8nv8?e=d83LLK

### 6. Współtworzenie dokumentu opisującego mechaniki/system monetyzacji do zaimplementowania w grze.
