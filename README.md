# humanizer (wersja z polskimi zasadami)

Skill dla Claude, dzięki któremu maile, pisma i dokumenty brzmią jak napisane przez człowieka. Usuwa myślniki (— i –), zwroty typu „warto zauważyć” i „kluczowy”, kalki z angielskiego, wyliczanki po trzy, puste zakończenia i inne typowe ślady AI. Treść, liczby, daty i nazwy zostają bez zmian.

Działa w Claude Code, aplikacji Claude i Google Antigravity. Używa się sam, bez proszenia, gdy piszesz z nim maila, pismo, wniosek, reklamację albo post.

## Instalacja w Claude Code (Linux, macOS, WSL)

```bash
curl -fsSL https://raw.githubusercontent.com/qwerpik/humanizer/main/install.sh | bash
```

Skrypt kopiuje skill do `~/.claude/skills/humanizer` i dopisuje do `~/.claude/CLAUDE.md` krótką regułę, żeby działał w każdej sesji. Ponowne uruchomienie aktualizuje skill.

Ręcznie:

```bash
git clone https://github.com/qwerpik/humanizer ~/.claude/skills/humanizer
```

## Instalacja w Antigravity (Google)

Ta sama komenda co wyżej. Jeśli na komputerze jest folder `~/.gemini`, skrypt dodaje skill do `~/.gemini/config/skills/humanizer` i stałą regułę do `~/.gemini/GEMINI.md`. Po instalacji otwórz nową rozmowę w Antigravity i sprawdź w panelu agenta (Customizations), czy `humanizer` jest na liście.

Ręcznie (np. na Windowsie): rozpakuj `humanizer.zip` z [Releases](https://github.com/qwerpik/humanizer/releases) do `~/.gemini/config/skills/`, tak żeby powstał folder `humanizer` z plikiem `SKILL.md` w środku.

## Instalacja w aplikacji Claude (claude.ai, desktop)

1. Pobierz `humanizer.zip` z zakładki [Releases](https://github.com/qwerpik/humanizer/releases).
2. W Claude otwórz Ustawienia → Capabilities → Skills i wgraj plik ZIP.
3. Włącz skill przełącznikiem.

## Jak używać

- Po prostu poproś o tekst: „Napisz maila do spółdzielni, że chcę zmienić termin przeglądu”. Wynik od razu jest bez śladów AI.
- Gotowy tekst do poprawy: „Popraw, żeby brzmiało po ludzku:” i wklej.
- Do opowiadań i postów skill ma wbudowany wzór polskiej prozy (§28). Do maili nie jest używany.
- Wklej kilka swoich starych maili jako próbkę, a Claude dopasuje się do Twojego stylu.

## Uczciwie

Skill usuwa to, po czym ludzie i redaktorzy rozpoznają tekst AI. Żadne narzędzie nie daje gwarancji, że detektor AI nic nie wykryje. Najlepszy efekt daje własna próbka stylu i przeczytanie tekstu przed wysłaniem.

## Źródło i licencja

Fork [blader/humanizer](https://github.com/blader/humanizer) (MIT), oparty na wikipedyjnym „[Signs of AI writing](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing)”. Ta wersja dodaje polskie zasady (§27), przykład polskiej prozy (§28), tryb automatyczny przy pisaniu i skrypt instalacyjny. Licencja MIT, patrz `LICENSE`.
