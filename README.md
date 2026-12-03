# Associació semàntica

A word association game built with **Godot 4.7.2** and **GDScript**. Read the target word and choose its closest associate from four options. Use the game to practise semantic processing, vocabulary, verbal reasoning, and attention.

## Screenshots

![An active question at the Fàcil difficulty level.](screenshots/gameplay-01.png)

*An active question at the Fàcil difficulty level.*

![An Avançat question immediately after a correct selection.](screenshots/gameplay-02.png)

*An Avançat question immediately after a correct selection.*

## Video Demonstration

[![Watch the Semantic Association gameplay demonstration on YouTube](https://i.ytimg.com/vi/qNzI6LHVXlg/hqdefault.jpg)](https://youtu.be/qNzI6LHVXlg)

## How to play

1. Choose **Fàcil**, **Intermedi**, or **Avançat**. The first question appears automatically.
2. Read the target word and select the most closely related answer.
3. Use the on-screen feedback to check the answer. The next question appears automatically.

Each round earns **10 points** for a correct answer. Play for as many rounds as you like. Use **So activat / So desactivat** to toggle sound. The game keeps the top three positive session scores locally.

## Difficulty

- **Fàcil (Easy)** — familiar words and everyday associations.
- **Intermedi (Intermediate)** — more specific vocabulary, common functions, and conceptual relationships.
- **Avançat (Advanced)** — abstract and specialized vocabulary with closer distractors.

The UTF-8 vocabulary contains **150 questions**, with 50 per difficulty. Answer positions are shuffled. Each difficulty draws from its own shuffled pool, which is reused after all its questions have appeared.

## Requirements

- **Godot 4.7.2 Standard** with GDScript support.
- A graphics driver that supports Godot’s GL Compatibility renderer.
- Git to clone the project, or download the ZIP from GitHub.

The game runs locally without add-ons. The Web export preset requires matching Godot export templates.

## Installation and running

```sh
git clone https://github.com/domadordelvent/semantic-association.git
cd semantic-association
```

Import `project.godot` in the Godot Project Manager, then press **F5**. To run from a terminal with Godot on your PATH:

```sh
godot --path .
```

## Results export

**Reiniciar** (Restart), changing difficulty, or closing the desktop window normally ends the session. A session must contain at least one completed round to be exported.

Desktop results are saved as individual UTF-8 JSON files in `user://cognitive-results/semantic_association/`. Set the `COGNITIVE_RESULTS_DIR` environment variable before launch to use a different parent directory. Each file uses the Cognitive Results format, including the game ID `semantic_association`, a session ID, and the UTC timestamp. Both `game_id` and `timestamp_utc` are included.

The export includes question counts, accuracy, score, mean reaction time, population standard deviation, session duration, and difficulty. The timer starts when the question and choices are first drawn and stops on selection. Reaction times and session duration are in milliseconds.

In a standalone Web export, use **Baixa l’últim resultat** (Download the latest result) after restarting or changing difficulty. When the game is hosted through Cognitive Games Web, completed sessions appear in **Results**, where the site offers JSON export.

## Catalan language support

The game interface, instructions, vocabulary, and feedback are in Catalan. The bundled DejaVu Sans font and UTF-8 data preserve accented letters, the diaeresis, the cedilla, and the geminated L (`l·l`). The font license is included in `fonts/LICENSE.txt`.

## Clinical disclaimer

This game is intended for cognitive practice. It is not a validated clinical assessment tool and should not be used for diagnosis or clinical decision-making.

## Odoo Integration

Play inside [Cognitive Games for Odoo 18 Community](https://github.com/domadordelvent/odoo-cognitive-games) from **Cognitive Games → Play**. Completed sessions sync to the signed-in account and appear in **Results** and **Statistics**.

![Game running inside Cognitive Games Play](screenshots/odoo/play.png)

*Play shows the original game running inside Odoo 18 Community.*

![Odoo Results showing fictional game sessions](screenshots/odoo/results.png)

*Results lists fictional sessions and the metrics recorded by the game.*

![Odoo Statistics showing score and average accuracy over time](screenshots/odoo/statistics.png)

*Statistics shows the native charts for score and average accuracy side by side.*

## License

The project code is licensed under the [MIT License](LICENSE). The bundled DejaVu Sans font is distributed under its [third-party license](fonts/LICENSE.txt).
