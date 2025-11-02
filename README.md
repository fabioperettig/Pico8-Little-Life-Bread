<img align="center" alt="Pico8" height="60" width=auto src=https://upload.wikimedia.org/wikipedia/commons/6/61/PICO-8_logo.svg><br>

# 🍞 Little Life Bread v1.0

> “Even a slice of bread can have a complex life.”

Little Life Bread is a small virtual life simulator built entirely inside **PICO-8**, using pure **Lua**.  
It’s a lighthearted homage to *The Sims*, but instead of humans… you care for a little slice of bread 🍞 with feelings, needs, and moods.

---

## 🧠 Concept

Your bread friend has **four basic needs**:
- 🍩 **Hunger** – Feed it before it gets too hungry!  
- 💧 **Bathroom** – …because even bread needs to go sometimes.  
- 🎵 **Fun** – Keep it entertained with some tunes!  
- 💬 **Social** – Bread gets lonely too, you know?

Each need slowly decreases over time, and pressing the corresponding button replenishes it.  
If ignored, your bread’s mood will visibly change — from happy to sad, to full existential despair.

---

## 🎮 Gameplay

| Button | Need | Effect |
|--------|------|---------|
| ⬆️ | Hunger | Feeds your bread |
| ⬅️ | Bathroom | Helps it relieve itself |
| ⬇️ | Fun | Makes it play and smile again |
| ➡️ | Social | Gives it some company |

Your goal: keep all the needs balanced so the bread stays happy and alive.  
Neglect it… and watch it crumble emotionally (and literally).

---

## ⚙️ Core Mechanics

Each frame, the script:
1. Decreases the **mood** values for all needs.
2. Uses `mid()` to keep values within 0–50.
3. Changes sprites dynamically depending on the bread’s state (happy, sad, angry, etc.).
4. Displays interactive buttons and bars for needs.
5. Uses `btnp()` to trigger “need boosts” with a cooldown system.

```lua
if btnp(⬆️) and timer > 20 then
  butn.up.spr = 96
  mood.hunger += 10
  mood.hunger = mid(10, mood.hunger, 50)
  timer = 0
end
```
## 🧩 Structure

Main functions used:
- _init() – Initializes global values, objects, sprites and buttons
- _update() – Handles logic, input, and mood decay
- _draw() – Renders sprites, bars, and UI
- btncmd() – Controls button logic and cooldowns

````lua
function btncmd()
	
	timer+=1
	
	if btnp(⬆️) and timer > 20 then
		butn.up.spr = 96
	 mood.hunger += 10
	 mood.hunger = mid(10,mood.hunger,50)
		timer=0
	end
	
	if btnp(⬅️) and timer > 20 then
		butn.lf.spr = 98
		mood.bathroom += 10
		mood.bathroom = mid(10,mood.bathroom,50)
		timer=0	
	end
	
	if btnp(⬇️) and timer > 20 then
		butn.dw.spr = 100
		mood.fun += 10
		mood.fun = mid(10,mood.fun,50)
		timer=0	
	end
	
	if btnp(➡️) and timer > 20 then
		butn.rt.spr = 102
		mood.social += 10
		mood.social = mid(10,mood.social,50)
		timer=0	
	end
end
````

Sprites and layout are handcrafted in the PICO-8 editor using a 16×16 pixel style with the default palette.

---

## 💾 Technical Info
Built for PICO-8 Education Edition
Written entirely in Lua
Screen: 128×128 pixels
Uses manual sprite scaling via sspr()

---

## 🧡 Credits

**Code & Pixel Art:** Fabio Peretti Guimarães 🇧🇷 <br>
**PICO-8 by Lexaloffle**

“Care for your bread, and it will rise.”