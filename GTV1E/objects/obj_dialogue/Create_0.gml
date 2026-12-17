// Диалог при входе в комнату.
// Каждая строка: [имя, текст, спрайт эмоции] — отдельное окно диалога.
lines = [
    ["You", "...", girl_ed_rf_cm],
    ["You", "Well, at least it's quiet here.", girl_el_rf_om]
];
page = 0;       // номер окна, которое сейчас показано
active = true;  // true = диалог на экране, false = скрыт

// Чтобы потом запустить другой диалог (например, по клику на шарик):
// with (obj_dialogue) {
//     lines = [["You", "Oh, I remember this one.", girl_ce_rf_om]];
//     page = 0;
//     active = true;
// }
