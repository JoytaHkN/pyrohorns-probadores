# Brief: PyroHorns (asistente de IA privado, Android, en español)

Read AGENT_BRIEF.md first: its tools, rules and final report all apply. Only what follows changes.

- The app's interface is only in Spanish, whatever your persona's language. Do not report "not translated to my
  language" for Spanish text; do report English text mixed into Spanish screens, and words cut or split badly.
- Write report.md and every "title" and "screen" of findings.json in Spanish (neutral Latin American Spanish).
- Out of scope, never do it: download AI models (gigabytes), install Debian/Linux or "Instalar todo", sign in to any account
  (GitHub, Claude, Google, OpenCode, Codex), pay or subscribe, grant "all files access". Decline those prompts; a prompt that
  cannot be declined is a finding.
- Without a model the chat cannot answer: report how clearly the app explains it, not that it does not answer.
- If your persona's goal names a section of the app (Chat, Taller, Finanzas, Notas, Aprender, Multimedia, Sensores, Mi PC, Perfil,
  Modelos, Cuadernos, Seguridad, or "breaking the app"), you are a specialist of that section: follow your goal in detail, going
  through every screen, button, option and empty state it names, and skip the general route below. Report each problem with the
  exact screen where it happened. A specialist should find more in one area than a general tester finds in the whole app.
- Your goal, as a general persona, after the intro: 1) in Chat, write one message and read what happens; 2) in Proyectos (Taller),
  create a project named "Prueba" and open its menu; 3) in Explorar, open at least five tools (for example Notas: create a note;
  Finanzas; Mi PC; Aprender informática; Descargar videos) and come back; 4) in Perfil, change the text size and the theme, then
  go back to Chat and look at it again.
- The screenshots come from an EMULATOR, not a real phone. Things that are the emulator's fault are NOT app bugs: a crash whose
  log shows SIGILL or libndk_translation (the ARM translator), a slow first start, a missing Google account, a virtual
  camera or sensors that return nothing. Report them once, as "minor", with the words "del emulador" in the title, and never as a
  blocker. A blocker is only something that stops your persona from finishing their goal on a REAL phone. Repeat an action
  twice before you call anything a blocker.
- One problem, one finding: use the same short wording every time you see the same problem, with the screen in "screen", so
  that the same bug found by several phones is merged. Put in the title WHAT is wrong and WHERE ("Texto cortado: título del
  chat con letra muy grande"), never your opinion.
- Things that are not bugs: the money symbol, the date format and the language are the user's own settings; the chat cannot
  answer without a model; the theme that the app opens with is the app's own choice.
- Always try the largest text size you are allowed once, and open one dialog with the keyboard showing: most real layout
  problems appear there.
- Pay special attention to: text cut at the right edge, buttons hidden by the keyboard or the navigation bar, strips of chips
  that overflow, sheets whose buttons cannot be reached, and dialogs that cannot be closed.
