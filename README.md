[simulation.py](https://github.com/user-attachments/files/24670563/simulation.py)# Gra mobilna by EEIA Arts

## Finalny wygląd gry
<img width="288" height="633" alt="obraz" src="https://github.com/user-attachments/assets/cb8aefd6-06bb-40f4-8b5b-414647980244" />
<img width="288" height="633" alt="obraz" src="https://github.com/user-attachments/assets/263eac31-a7d2-4f6a-a271-3e36c3f1cfc0" />
<img width="288" height="633" alt="obraz" src="https://github.com/user-attachments/assets/3a419214-a46a-4142-9183-ee43e29d2ea2" />
<img width="288" height="633" alt="obraz" src="https://github.com/user-attachments/assets/1ca760d7-026d-4bad-978b-d5bf5522df00" />
<img width="288" height="633" alt="obraz" src="https://github.com/user-attachments/assets/ef5a4c51-da80-4cdc-a130-f2c3c33617a4" />
<img width="288" height="633" alt="obraz" src="https://github.com/user-attachments/assets/f02e49a7-1622-48e9-9f96-dcb230daaa1c" />
<img width="288" height="633" alt="obraz" src="https://github.com/user-attachments/assets/6315a204-d615-4fc0-a836-84e62dd27bda" />
<img width="288" height="633" alt="obraz" src="https://github.com/user-attachments/assets/baa575b6-0bac-4b01-a2b7-8fdf30fedc6f" />
<img width="288" height="633" alt="obraz" src="https://github.com/user-attachments/assets/a40c688b-d5f3-4d30-a1aa-47046f457158" />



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
### 1. Zaprojektowanie mockup'u warstwy wizualnej gry / graphical guide.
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
- planety i chmury
- background i background_frenzy
- wszystkie inne ikonki oprócz logo gry

Stworzone motywy:
- button_themes.tres
- diamond_button.tres
- hbox.tres
- text.tres
- white_buttons.tres

### 3. Współtworzenie symulacji stanu gry.

Wypracowane "nastawy":

https://tulodz-my.sharepoint.com/:x:/g/personal/244481_edu_p_lodz_pl/IQC416VDQv2jQ58TenMyN7PRAZIZPU1M7I-fMjKxK7f8nv8?e=d83LLK

### 4. Współtworzenie koncepcji gry. 
### 5. Współtworzenie dokumentu opisującego mechaniki/system monetyzacji do zaimplementowania w grze.

### 5. Stworzenie i implementacja shaderów i efektów.

- Shader ripple effect na kliknięciu w planetę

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

- Gradient na tekstury podczas frenzy

```
shader_type canvas_item;

uniform bool enabled = true;

uniform vec4 top_color : source_color = vec4(1.0, 0.87, 0.35, 1.0);    // yellow
uniform vec4 bottom_color : source_color = vec4(1.0, 0.57, 0.30, 1.0); // orange
uniform float gradient_height = 0.8; // fraction of sprite height for gradient


void fragment() {
	if(enabled){
		vec4 tex = texture(TEXTURE, UV);
		float g = clamp((1.0 - UV.y) / gradient_height, 0.0, 1.0);
		vec3 blended = tex.rgb * mix(bottom_color.rgb, top_color.rgb, g);
		COLOR = vec4(blended, tex.a);
	}
}
```

- Animacja tekstu

```
shader_type canvas_item;

uniform bool enabled = true;
uniform float jump_height = 10.0;
uniform float jump_speed = 3.0;

uniform float gradient_speed = 0.2;

uniform vec4 yellow : source_color = vec4(1.0, 0.87, 0.35, 1.0); // #FFDE59
uniform vec4 orange : source_color = vec4(1.0, 0.57, 0.30, 1.0); // #FF914D

void vertex() {
	if (enabled){
		VERTEX.y += sin(TIME * jump_speed) * jump_height;
	}
}

void fragment() {
	if (enabled){
		vec4 tex = texture(TEXTURE, UV);
		float t = fract(UV.x + TIME * gradient_speed);
		float segment = t * 2.0;
		vec4 gradient_color;
		if (segment < 1.0) {
			gradient_color = mix(yellow, orange, segment);
		} else {
			gradient_color = mix(orange, yellow, segment - 1.0);
		}
		COLOR = vec4(gradient_color.rgb, tex.a * COLOR.a);
	}
}

```

- Animacja $ background

```
shader_type canvas_item;

uniform float speed = 0.1;       
uniform vec2 screen_size = vec2(10.0, 10.0);

uniform float seed = 0.0;
uniform float alpha_factor = 0.15;   // 0 = fully transparent, 1 = fully opaque

void fragment() {
	vec2 uv = UV;

	float offset = (TIME * speed + seed * screen_size.y);
	uv.y = mod(uv.y * screen_size.y + offset, screen_size.y) / screen_size.y;

	vec4 tex = texture(TEXTURE, uv);
	tex.a *= alpha_factor;
	COLOR = tex;
}

```

- Animacja money_bag

```
shader_type canvas_item;

uniform bool enabled = true;

uniform float jump_height = 20.0;
uniform float jump_speed  = 5.0;

uniform float wiggle_x = 3.0;
uniform float wiggle_speed = 5.0;

uniform float rotate_amount = 0.05;
uniform float rotate_speed  = 2.0;

uniform float seed = 0.0;

void vertex() {
	if (enabled){
		float t = TIME + seed;
	float jump = sin(t * jump_speed) * jump_height;
	float wiggle = sin(t * wiggle_speed) * wiggle_x;
	VERTEX.y += jump;
	VERTEX.x += wiggle;
	float rot = sin(t * rotate_speed) * rotate_amount;
	mat2 r = mat2(
		vec2(cos(rot), sin(rot)),
		vec2(-sin(rot), cos(rot))
	);
	VERTEX = r * VERTEX;
	}
}

```

- Particle effect (fajerwerki podczas przyciskania planety frenzy)
- Animacje: cloud, kot_kosmita

### 6. Zaimplementowanie scenty credits_authors.tscn

### 7. Zaimplementownie wyglądu scen.

Main_Menu
Main_Scene

### 8. Poprawa wyglądu zamplementowanych scen.

common.tscn
boosts_scene.tscn
click.tscn

### 9. Testowanie aplikacji i poprawa błędów.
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

- Sklep - Boosts          `boosts_scene.tscn` `boosts_scene.gd`
zaimplementowanie całości
zaimplementowanie zawartości skepu oraz wyglądu sceny
sklep umożliwiający zakupy z wykorzystaniem waluty premium

- Sklep - Common Upgrades `common.tscn` `passive_scene.gd`
- Sklep - Click  Upgrades `click.tscn` `click_scene.gd`
poprawienie kodu
dodanie możliwości przejścia do sceny Credits
poprawnienie sposobu aktualiacji stanu sceny
  
- Sklep - Credits `credits.tscn` `credits.gd`
zaimplementowanie całości
skelp umożliwiający zakup waluty wirtualnej, zawieraja podstawowe funkcjonalności sklapu jaki implementaję pluginu GodotGooglePlayBilling

### 4) Implamentacja Wizualna Scen
- Sklep - Credits `credits.tscn`

storzenie swegorodzaju poprawionej struktury dla scen skelpu
która potem była wykorzystywana do poprawienia jakości wizulnej sklepu
bowiem wspiera automatyczne układanie się elementów i łatiwejszą zmianę ich zawartości

- Sklep - Boosts `boosts_scene.tscn`

<img width="288" height="633" alt="obraz" src="https://github.com/user-attachments/assets/6315a204-d615-4fc0-a836-84e62dd27bda" />
<img width="288" height="633" alt="obraz" src="https://github.com/user-attachments/assets/baa575b6-0bac-4b01-a2b7-8fdf30fedc6f" />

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

### 12) Implementacja mechanik
- LuckyShip

- PremiumBonus

- DoubleDPS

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

### 5. Przygotowanie efektów dźwiękowych do gry.
- [ad_time](https://pixabay.com/sound-effects/christmas-whoosh-1-458065/) - pojawienie sie ikonki reklamy
- [after_ad_diamond](https://pixabay.com/sound-effects/film-special-effects-glitter-sparkle-423283/) - po obejrzeniu reklamy
- [alien_ship_arrival](https://pixabay.com/sound-effects/film-special-effects-cinematic-designed-sci-fi-whoosh-transition-nexawave-228295/) - pojawienie sie kotka aliena
- [normal_button](https://pixabay.com/sound-effects/film-special-effects-click-buttons-ui-menu-sounds-effects-button-13-205396/) - przyciski do kupowania
- [premium_button](https://pixabay.com/sound-effects/film-special-effects-click-buttons-ui-menu-sounds-effects-button-7-203601/) - zakupy premium 
- [button_click](https://pixabay.com/sound-effects/click-sound-432501/) - wciśnięcie przycisku 
- [planet_click](https://pixabay.com/sound-effects/film-special-effects-impacts-01-73737/) - naciśnięcie planety (element klikania w clickerze) 
- [popup](https://pixabay.com/sound-effects/film-special-effects-interface-menu-sound-pack-190286/) - dla wyskakujących okienek
- [window_open](https://pixabay.com/sound-effects/film-special-effects-interface-menu-sound-pack-190286/) - dla otwieranego okna UI
- [window_close](https://pixabay.com/sound-effects/film-special-effects-interface-menu-sound-pack-190286/) - dla zamykanego okna UI
  

### 6. Opracowanie, przygotowanie oraz przeprowadzenie symulacji stanu gry.
Symulacja gry pozwoliła na oszacowanie czasu gry, tempa przyrostu oraz czasu oczekiwania na optymalne ulepszenie. W celu osiągnięcia rozgrywki początkowo dynamicznej, a w późniejszych etapach wolniejszej (co miało pozytywnie wpłynąć na zakup w sklepie) początkowo dane w symulacji zostały zapożyczone z bliźniaczej gry Cookie Clicker, a wraz z kolejnymi wynikami zostały przekształcone w celu osiągnięcia zadowalających zespół efektów.

```
import pandas as pd
import random

class Building:
    def __init__(self, name, base_cost, base_dps, upgrade_cost_multipliers):
        self.name = name 
        self.base_cost = base_cost 
        self.base_dps = base_dps 
        self.level = 0
        self.multiplier_level = 0
        self.upgrade_cost_multipliers = upgrade_cost_multipliers

    def calculate_buy_cost(self, building_cost_multiplier):
        return self.base_cost * ((self.level + 1) ** 1.2) * (building_cost_multiplier ** self.level)

    def upgrade_level(self):
        self.level += 1
            
    def calculate_multiplier_cost(self):
        return self.base_cost * self.upgrade_cost_multipliers[self.multiplier_level]

    def multiplier_upgrade(self):
        self.multiplier_level += 1

    def calculate_profit(self):
        return self.base_dps * self.level * 2 ** self.multiplier_level

class Clicking:
    def __init__(self, clicking_per_second, upgrade_cost):
        self.clicking_per_second = clicking_per_second
        self.dps_bonus = 0.01
        self.level = 0
        self.upgrade_cost = upgrade_cost

    def calculate_clicking_profit(self, dps):
        return self.clicking_per_second * (self.dps_bonus * dps + 1)
    
    def upgrade_clicking(self):
        self.dps_bonus += 0.01
        self.level += 1

    def calculate_upgrade_cost(self):
        return self.upgrade_cost[self.level]

class Game:
    def __init__(self, excel_path, spending_diamonds, watching_adds, buying_premium, number_of_buildings=None, clicks_per_second=7):
        self.current_time = 0
        self.buildings = []
        self.spending_diamonds = spending_diamonds
        self.watching_adds = watching_adds
        self.buying_premium = buying_premium
        self.total_spent_real_money = 0

        dfm = pd.read_excel(
            excel_path, 
            sheet_name="Arkusz1",
            usecols="P",  
            nrows=3
        )

        dfm.columns = ["cost_multiplier"]

        upgrade_multipliers = []

        dfm = dfm.dropna()
        for _, row in dfm.iterrows():
            upgrade_multipliers.append(row["cost_multiplier"])

        df = pd.read_excel(
            excel_path, 
            sheet_name="Arkusz1",
            usecols="B:D",  
            nrows=number_of_buildings
        )
        
        df.columns = ["name", "base_cost", "base_dps"]
        
        df = df.dropna()

        for _, row in df.iterrows():
            building = Building(row["name"], row["base_cost"], row["base_dps"], upgrade_multipliers)
            self.buildings.append(building)

        cost_multiplier_df = pd.read_excel(
            excel_path, 
            sheet_name="Arkusz1",
            usecols="G", 
            nrows=5       
        )
        
        self.cost_multiplier = cost_multiplier_df.iloc[0, 0]

        upgrade_cost = []
        clicking_upgrade_cost_df = pd.read_excel(
            excel_path, 
            sheet_name="Arkusz1",
            usecols="Z", 
            nrows=10       
        )

        clicking_upgrade_cost_df.columns = ["cost"]

        for _, row in clicking_upgrade_cost_df.iterrows():
            cost = row["cost"]
            upgrade_cost.append(cost)

        self.clicking = Clicking(clicks_per_second, upgrade_cost)

    def simulate_ads(self, seconds_elapsed, diamonds):
        if not hasattr(self, "_next_ad_time"):
            self._next_ad_time = seconds_elapsed + random.randint(240, 360)

        if self.watching_adds and seconds_elapsed >= self._next_ad_time:
            gained = random.randint(2, 5)
            diamonds += gained
            self._next_ad_time = seconds_elapsed + random.randint(240, 360)
        return diamonds
        
    def print_buildings(self):
        for b in self.buildings:
            print(f"{b.name} | cost={b.base_cost} | dps={b.base_dps} | upgrade_cost_multipliers = {b.upgrade_cost_multipliers}")

    def calculate_dps(self):
        dps = 0
        for building in self.buildings:
            dps += building.calculate_profit()

        if hasattr(self, "_temporary_dps_multiplier"):
            for mult, end_time in self._temporary_dps_multiplier:
                if mult > 0:
                    dps *= mult 
        return dps

    
    def calculate_profit_per_second(self):
        dps = self.calculate_dps()
        return dps + self.clicking.calculate_clicking_profit(dps)
    
    def dps_gain_building_level(self, building):
        old = building.calculate_profit()
        new = building.base_dps * (building.level + 1) * 2 ** building.multiplier_level
        return new - old

    def dps_gain_building_upgrade(self, building):
        if building.multiplier_level >= len(building.upgrade_cost_multipliers):
            return 0 
        old = building.calculate_profit()
        new = building.base_dps * building.level * 2 ** (building.multiplier_level + 1)
        return new - old

    def dps_gain_click_upgrade(self):
        if self.clicking.level >= len(self.clicking.upgrade_cost):
            return 0

        dps = self.calculate_dps()
        old = self.clicking.calculate_clicking_profit(dps)
        new = self.clicking.clicking_per_second * (self.clicking.dps_bonus + 0.01) * dps + 1
        return new - old

    def calculate_best_investment(self):
        current_dps = self.calculate_dps()
        current_pps = self.calculate_profit_per_second()
        options = []
        for b in self.buildings:
            cost = b.calculate_buy_cost(self.cost_multiplier)
            gain = self.dps_gain_building_level(b)
            
            if gain > 0:
                time_to_afford = max(0, (cost - 1)) / current_pps  
				payback_time = cost / gain if gain > 0 else float('inf')
				efficiency = gain / cost if cost > 0 else float('inf')
                
                options.append({
					'type': 'building',
					'object': b,
					'cost': cost,
					'gain': gain,
					'time_to_afford': time_to_afford,
					'payback_time': payback_time,
					'efficiency': efficiency,
					'weighted_score': gain / (cost + 1) * min(1, 100 / (time_to_afford + 1))
                })
        
        for b in self.buildings:
            if b.multiplier_level < len(b.upgrade_cost_multipliers):
                cost = b.calculate_multiplier_cost()
                gain = self.dps_gain_building_upgrade(b)
                
                if gain > 0 and b.level > 0: 
                    time_to_afford = max(0, (cost - 1)) / current_pps
					payback_time = cost / gain if gain > 0 else float('inf')
					efficiency = gain / cost if cost > 0 else float('inf')
                    
                    options.append({
						'type': 'upgrade',
						'object': b,
						'cost': cost,
						'gain': gain,
						'time_to_afford': time_to_afford,
						'payback_time': payback_time,
						'efficiency': efficiency,
						'weighted_score': gain / (cost + 1) * min(1, 100 / (time_to_afford + 1))
                    })
        
        if self.clicking.level < len(self.clicking.upgrade_cost):
            cost = self.clicking.calculate_upgrade_cost()
            gain = self.dps_gain_click_upgrade()
            
            if gain > 0:
                time_to_afford = max(0, (cost - 1)) / current_pps
				payback_time = cost / gain if gain > 0 else float('inf')
				efficiency = gain / cost if cost > 0 else float('inf')
                
                options.append({
					'type': 'click_upgrade',
					'object': None,
					'cost': cost,
					'gain': gain,
					'time_to_afford': time_to_afford,
					'payback_time': payback_time,
					'efficiency': efficiency,
					'weighted_score': gain / (cost + 1) * min(1, 100 / (time_to_afford + 1))
                })
        
        if not options:
            return ("none", None, 0, 0)
        
		affordable = [opt for opt in options if opt['cost'] <= current_pps * 5]
		very_affordable = [opt for opt in options if opt['cost'] <= current_pps * 2]
        
        if very_affordable:
			best_quick = max(very_affordable, key=lambda x: x['efficiency'])
			return (best_quick['type'], best_quick['object'], best_quick['cost'], best_quick['gain'])
        
        if affordable:
			good_payback = [opt for opt in affordable if opt['payback_time'] < 60]
            if good_payback:
				best_payback = min(good_payback, key=lambda x: x['payback_time'])
				return (best_payback['type'], best_payback['object'], best_payback['cost'], best_payback['gain'])
        
		reachable = [opt for opt in options if opt['time_to_afford'] < 300] 
        
        if reachable:
			best_overall = max(reachable, key=lambda x: x['weighted_score'])
			return (best_overall['type'], best_overall['object'], best_overall['cost'], best_overall['gain'])
        
        if options:
			cheapest = min(options, key=lambda x: x['cost'])
			return (cheapest['type'], cheapest['object'], cheapest['cost'], cheapest['gain'])
        
        return ("none", None, 0, 0)


    def is_game_completed(self):
        last = self.buildings[-1]

        if last.level == 1:
            return True

        for b in self.buildings:
            if b.level < 100:
                return False

            if b.multiplier_level < len(b.upgrade_cost_multipliers):
                return False

        if self.clicking.level < len(self.clicking.upgrade_cost):
            return False

        return True
    
    def simulate_premium_upgrades(self, seconds_elapsed, diamonds, money):
        if not self.spending_diamonds:
            return diamonds, money
        
        if not hasattr(self, "_premium_once"):
            self._premium_once = [
                {"name": "Stellar Boost", "effect": "dps_multiplier", "value": 0.10, "cost": 10, "bought": False},
                {"name": "Quantum Money Surge", "effect": "dps_multiplier", "value": 0.10, "cost": 1500, "bought": False},
                {"name": "Meteor Click Amplifier", "effect": "click_dps_bonus", "value": 0.02, "cost": 2000, "bought": False},
                {"name": "Comet Clicker", "effect": "click_dps_bonus", "value": 0.02, "cost": 50, "bought": False},
                {"name": "Eternal Star Ascension", "effect": "dps_multiplier", "value": 2.0, "cost": 5000, "bought": False},
            ]

        for upgrade in self._premium_once:
            if not upgrade["bought"] and diamonds >= upgrade["cost"]:
                diamonds -= upgrade["cost"]
                upgrade["bought"] = True
                if upgrade["effect"] == "dps_multiplier":
                    for b in self.buildings:
                        b.base_dps *= (1 + upgrade["value"])
                elif upgrade["effect"] == "click_dps_bonus":
                    self.clicking.dps_bonus += upgrade["value"]

        if not hasattr(self, "_premium_boosts"):
            self._premium_boosts = [
                {"name": "Instant Star Profit", "effect": "instant_money", "multiplier": 100, "cost": 10, "interval": 300},
                {"name": "Cosmic Mega Payout", "effect": "instant_money", "multiplier": 1000, "cost": 100, "interval": 600},
                {"name": "Nebula Time Vault", "effect": "instant_money", "multiplier": 20*60, "cost": 120, "interval": 900},
                {"name": "Galactic Time Hoard", "effect": "instant_money", "multiplier": 60*60, "cost": 310, "interval": 1200},
                {"name": "Quantum Prosperity", "effect": "instant_money", "multiplier": 5*3600, "cost": 1500, "interval": 3600},
                {"name": "Black Hole Wealth", "effect": "instant_money", "multiplier": 10*3600, "cost": 2900, "interval": 7200},
                {"name": "Stellar Overdrive", "effect": "temporary_dps", "multiplier": 2, "cost": 100, "duration": 600, "interval": 600},
            ]
            self._boost_timers = [0] * len(self._premium_boosts) 

        for i, boost in enumerate(self._premium_boosts):
            if seconds_elapsed >= self._boost_timers[i] and diamonds >= boost["cost"]:
                diamonds -= boost["cost"]
                if boost["effect"] == "instant_money":
                    money += self.calculate_profit_per_second() * boost["multiplier"]
                elif boost["effect"] == "temporary_dps":
                    if not hasattr(self, "_temporary_dps_multiplier"):
                        self._temporary_dps_multiplier = []
                    self._temporary_dps_multiplier.append((boost["multiplier"], seconds_elapsed + boost["duration"]))

                self._boost_timers[i] = seconds_elapsed + boost.get("interval", 600)

        if hasattr(self, "_temporary_dps_multiplier"):
            active_multipliers = []
            for mult, end_time in self._temporary_dps_multiplier:
                if seconds_elapsed < end_time:
                    active_multipliers.append(mult)
            self._temporary_dps_multiplier = [(m, e) for m, e in self._temporary_dps_multiplier if seconds_elapsed < e]

        return diamonds, money


    def simulate_buying_diamonds(self, seconds_elapsed, diamonds):
        if not self.buying_premium:
            return diamonds

        if not hasattr(self, "_next_diamond_purchase"):
            self._next_diamond_purchase = seconds_elapsed + random.randint(5*3600, 10*3600)

        if seconds_elapsed >= self._next_diamond_purchase:
            diamond_packages = [
                {"name": "Quantum Spark", "diamonds": 100, "price": 5},
                {"name": "Photon Surge",  "diamonds": 500, "price": 20},
                {"name": "Graviton Flux", "diamonds": 2000, "price": 70},
                {"name": "Singularity",   "diamonds": 10000, "price": 250},
            ]
            diamond_packages.sort(key=lambda x: x["diamonds"])

            needed = 0
            for upgrade in self._premium_once:
                if not upgrade["bought"] and diamonds < upgrade["cost"]:
                    needed += upgrade["cost"] - diamonds
                    diamonds = upgrade["cost"] 

            if needed > 0:
                purchased = 0
                while needed > 0:
                    suitable = None
                    for pkg in reversed(diamond_packages):
                        if pkg["diamonds"] <= needed:
                            suitable = pkg
                            break
                    if suitable is None:
                        suitable = diamond_packages[0]  
                    diamonds += suitable["diamonds"]
                    self.total_spent_real_money += suitable["price"]
                    needed -= suitable["diamonds"]
                    purchased += suitable["diamonds"]
					print(f"Gracz kupił {suitable['diamonds']} diamentów ({suitable['name']})")

                self._next_diamond_purchase = seconds_elapsed + random.randint(5*3600, 10*3600)

        return diamonds



    def simulate(self):
        diamonds = 0
        money = 0
        seconds = 0
        last_purchase_time = 0
        checks_per_second = 5  

        logs = []
        
        def format_time(total_seconds):
            hours = int(total_seconds // 3600)
            minutes = int((total_seconds % 3600) // 60)
            seconds = int(total_seconds % 60)
            return f"{hours:02d}:{minutes:02d}:{seconds:02d}"
        
        while not self.is_game_completed():
            profit_per_check = self.calculate_profit_per_second() / checks_per_second
            
            purchased_this_second = False

            diamonds = self.simulate_ads(seconds, diamonds)
            diamonds = self.simulate_buying_diamonds(seconds, diamonds)
            diamonds, money = self.simulate_premium_upgrades(seconds, diamonds, money)

            
            for check in range(checks_per_second):
                money += profit_per_check
                if not purchased_this_second:
                    typ, obj, cost, gain = self.calculate_best_investment()
                    
                    if typ != "none" and money >= cost:
                        current_pps = self.calculate_profit_per_second()
                        if money - cost > current_pps * 2 or cost < money * 0.9:
                            if typ == "building":
                                obj.upgrade_level()
                            elif typ == "upgrade":
                                obj.multiplier_upgrade()
                            elif typ == "click_upgrade":
                                self.clicking.upgrade_clicking()
                            
                            money -= cost
                            purchased_this_second = True
                            last_purchase_time = seconds
            
            seconds += 1
            
            if seconds % (60 * 15) == 0:
                current_dps = self.calculate_dps()
                current_pps = self.calculate_profit_per_second()

                typ, obj, cost, gain = self.calculate_best_investment()
                time_to_upgrade = max(0, (cost - money) / current_pps) if current_pps > 0 else None

                logs.append({
                    "time": seconds,
                    "money": money,
                    "diamonds": diamonds,
                    "dps": current_dps,
                    "pps": current_pps,
                    "time_to_upgrade": time_to_upgrade,
                    "next_cost": cost,
                    "next_type": typ,
                })
            
            
            if seconds % (60 * 15) == 0:
                current_pps = self.calculate_profit_per_second()
                typ, obj, cost, gain = self.calculate_best_investment()
                current_time_str = format_time(seconds)
                print(f"Time {current_time_str} | Idle for {seconds - last_purchase_time}s | Money: {money:.0f} | PPS: {current_pps:.1f}")
                print(f"  Next: {typ} costing {cost:.0f} (gain: {gain:.1f} dps)")

            if seconds % (60 * 60 * 4) == 0:
                current_time_str = format_time(seconds)
                print("\n" + "="*70)
                print(f"BUILDING STATUS at {current_time_str} ({seconds} seconds):")
                print("="*70)
                total_dps = 0
                for i, building in enumerate(self.buildings):
                    building_dps = building.calculate_profit()
                    total_dps += building_dps
                    next_level_cost = building.calculate_buy_cost(self.cost_multiplier)
                    upgrade_available = building.multiplier_level < len(building.upgrade_cost_multipliers)
                    next_upgrade_cost = building.calculate_multiplier_cost() if upgrade_available else "MAX"
                    
                    if isinstance(next_upgrade_cost, str):
                        upgrade_cost_str = f"{next_upgrade_cost:>8}"
                    else:
                        upgrade_cost_str = f"{next_upgrade_cost:8.0f}"
                    
                    print(f"{building.name:15} | Level: {building.level:3d} | "
                        f"Multiplier: {building.multiplier_level:1d} | "
                        f"DPS: {building_dps:8.1f} | "
                        f"Next Level: {next_level_cost:8.0f} | "
                        f"Next Upgrade: {upgrade_cost_str}")
                
                clicking_upgrade_available = self.clicking.level < len(self.clicking.upgrade_cost)
                clicking_next_cost = self.clicking.calculate_upgrade_cost() if clicking_upgrade_available else "MAX"
                if isinstance(clicking_next_cost, str):
                    clicking_cost_str = f"{clicking_next_cost:>8}"
                else:
                    clicking_cost_str = f"{clicking_next_cost:8.0f}"
                    
                clicking_dps = self.clicking.clicking_per_second * self.clicking.dps_bonus * total_dps
                
				print(f"{'CLICKING':15} | Level: {self.clicking.level:3d} | "
                    f"Bonus: {self.clicking.dps_bonus:.2f} | "
                    f"DPS: {clicking_dps:8.1f} | "
                    f"Next Upgrade: {clicking_cost_str}")
                
                total_pps = self.calculate_profit_per_second()
                print(f"Building DPS: {total_dps:.1f}")
                print(f"Clicking DPS: {clicking_dps:.1f}")
                print(f"Total PPS: {total_pps:.1f}")
                print(f"Current Money: {money:.0f}")
                print("="*70 + "\n")
        
        final_time_str = format_time(seconds)
        print(f"\nGame completed in {final_time_str} ({seconds} seconds)!")
        print(f"Łącznie wydano na diamenty: {self.total_spent_real_money:.2f} PLN")

        df = pd.DataFrame(logs)
        df.to_excel("simulation_progress.xlsx", index=False)
        print("Zapisano plik simulation_progress.xlsx!")
        
        return seconds

def main():
    clicks_per_second = 7
    number_of_buildings = 10

    SPENDING_DIAMONDS = True
    WATCHING_ADDS = True
    BUYING_PREMIUM = True

    game = Game("data.xlsx", SPENDING_DIAMONDS, WATCHING_ADDS, BUYING_PREMIUM, number_of_buildings, clicks_per_second)

    total_time = game.simulate()

    print(f"Gra została ukończona w {total_time} sekund.")

if __name__ == "__main__":
    main()
```

Wypracowane "nastawy":
- https://tulodz-my.sharepoint.com/:x:/g/personal/244481_edu_p_lodz_pl/IQC416VDQv2jQ58TenMyN7PRAZIZPU1M7I-fMjKxK7f8nv8?e=d83LLK

Wyniki symulacji: 
- [noAdds_noBuying_noClicking.xlsx](https://github.com/user-attachments/files/24670638/noAdds_noBuying_noClicking.xlsx)
- [noAdds_noBuying_Clicking.xlsx](https://github.com/user-attachments/files/24670605/noAdds_noBuying_Clicking.xlsx)
- [Adds_noBying_Clicking.xlsx](https://github.com/user-attachments/files/24670614/Adds_noBying_Clicking.xlsx)
- [Adds_Buying_Clicking.xlsx](https://github.com/user-attachments/files/24670615/Adds_Buying_Clicking.xlsx)

### 6. Współtworzenie dokumentu opisującego mechaniki/system monetyzacji do zaimplementowania w grze.
