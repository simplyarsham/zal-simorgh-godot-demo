import { readFile, writeFile } from "node:fs/promises";
import { fileURLToPath } from "node:url";
import path from "node:path";

const here = path.dirname(fileURLToPath(import.meta.url));
const framesDirectory = process.argv[2] || "frames_final";
const manifestPath = path.join(here, framesDirectory, "gallery.json");
const manifest = await readFile(manifestPath, "utf8");
const escapedManifest = manifest.replaceAll("</", "<\\/");

const html = `<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="color-scheme" content="dark">
  <title>The First Nest · Animation Review</title>
  <style>
    :root {
      color-scheme: dark;
      --ink: #e8e4d8;
      --muted: #9faab5;
      --panel: #13263d;
      --panel-raised: #1b334e;
      --gold: #c69b61;
      --line: #40546a;
      --selected: #f0c77d;
      font: 16px/1.5 system-ui, Segoe UI, sans-serif;
      background: #0c1929;
      color: var(--ink);
    }
    * { box-sizing: border-box; }
    body { margin: 0; min-height: 100vh; background: radial-gradient(ellipse at 68% 0%, #203654 0, #0c1929 60%); }
    header { max-width: 1440px; margin: auto; padding: 26px 30px 19px; border-bottom: 1px solid var(--line); }
    .eyebrow { color: var(--gold); text-transform: uppercase; letter-spacing: .13em; font-size: .73rem; font-weight: 700; }
    h1 { margin: 3px 0 2px; font-size: clamp(1.7rem, 3vw, 2.4rem); line-height: 1.15; }
    .subtitle { color: var(--muted); margin: 8px 0 0; }
    .count { display: inline-flex; margin-left: .5em; padding: 2px 9px; border: 1px solid #6c604b; border-radius: 999px; color: #f4d8a4; font-size: .85rem; vertical-align: .22em; }
    main { display: grid; grid-template-columns: minmax(270px, 360px) minmax(450px, 1fr); gap: 24px; max-width: 1440px; margin: auto; padding: 24px 30px 32px; }
    aside, .viewer { min-width: 0; }
    .actor-tabs { display: grid; grid-template-columns: repeat(3, 1fr); gap: 7px; margin-bottom: 17px; }
    button { font: inherit; color: var(--ink); background: var(--panel-raised); border: 1px solid var(--line); border-radius: 7px; cursor: pointer; transition: background .13s, border-color .13s, color .13s; }
    button:hover { border-color: var(--gold); }
    button:focus-visible, input:focus-visible { outline: 2px solid var(--selected); outline-offset: 2px; }
    .actor-tab { padding: 9px 5px; font-weight: 650; }
    .actor-tab[aria-pressed="true"] { background: #594c38; border-color: var(--gold); color: #ffe2ad; }
    .cue-heading { display: flex; align-items: baseline; justify-content: space-between; gap: 8px; margin: 0 0 9px; }
    h2 { margin: 0; font-size: 1.15rem; }
    #cue-count { color: var(--muted); font-size: .83rem; }
    .cue-list { display: grid; gap: 7px; max-height: min(66vh, 690px); overflow: auto; padding: 2px 5px 5px 1px; scrollbar-color: #53677d transparent; }
    .cue { display: flex; align-items: center; justify-content: space-between; gap: 10px; text-align: left; width: 100%; padding: 8px 11px; }
    .cue[aria-current="true"] { color: #ffdfa5; border-color: var(--gold); background: #433c32; box-shadow: inset 3px 0 var(--gold); }
    .cue-name { font-weight: 620; }
    .cue-meta { color: var(--muted); font-size: .75rem; white-space: nowrap; }
    .viewer { border: 1px solid var(--line); border-radius: 10px; background: rgb(12 25 41 / 78%); padding: 17px; }
    .viewer-title { display: flex; align-items: start; justify-content: space-between; gap: 14px; margin-bottom: 13px; }
    .viewer-title h2 { font-size: 1.35rem; }
    #origin { border: 1px solid #6c604b; border-radius: 999px; padding: 3px 9px; color: #f4d8a4; font-size: .75rem; white-space: nowrap; }
    .stage { display: grid; place-items: center; width: 100%; border: 1px solid #2e435a; border-radius: 7px; overflow: hidden; background: var(--panel); }
    canvas { display: block; width: min(100%, 960px, 72vh); height: auto; aspect-ratio: 4 / 3; }
    .controls { display: grid; grid-template-columns: auto auto auto auto minmax(110px, 1fr) auto; align-items: center; gap: 8px; margin-top: 13px; }
    .controls button { min-width: 40px; padding: 7px 10px; }
    #play { min-width: 84px; border-color: var(--gold); color: #ffe2ad; }
    #play-all { background: #594c38; border-color: var(--gold); color: #ffe2ad; }
    #scrub { width: 100%; accent-color: var(--gold); }
    #clock { color: var(--muted); font-size: .78rem; white-space: nowrap; text-align: right; font-variant-numeric: tabular-nums; }
    .status { display: flex; align-items: center; flex-wrap: wrap; gap: 8px 17px; margin-top: 9px; color: var(--muted); font-size: .82rem; }
    .status label { display: inline-flex; align-items: center; gap: 6px; }
    .status input { accent-color: var(--gold); }
    #sequence-state { color: #f4d8a4; }
    .note { max-width: 950px; margin: 18px 0 0; padding-top: 12px; border-top: 1px solid var(--line); color: var(--muted); font-size: .83rem; }
    kbd { border: 1px solid var(--line); border-radius: 4px; background: var(--panel); padding: 1px 5px; color: var(--ink); font: inherit; }
    @media (max-width: 820px) {
      main { grid-template-columns: 1fr; padding: 18px 16px 26px; }
      header { padding: 20px 16px 16px; }
      .cue-list { grid-template-columns: repeat(auto-fit, minmax(145px, 1fr)); max-height: 310px; }
      .cue { min-height: 50px; }
    }
    @media (max-width: 520px) {
      .controls { grid-template-columns: auto auto auto auto 1fr; }
      #clock { grid-column: 1 / -1; text-align: right; }
      .viewer { padding: 12px; }
      .viewer-title { flex-wrap: wrap; }
    }
  </style>
</head>
<body>
  <header>
    <div class="eyebrow">The First Nest · Phase 1B</div>
    <h1>Character animation review <span class="count" id="total-count"></span></h1>
    <p class="subtitle">Revised character rigs rendered in Godot at 960 × 720 and 30 fps. Select a cue or play the full sequence.</p>
  </header>
  <main>
    <aside aria-label="Character and animation selection">
      <div class="actor-tabs" id="actor-tabs" role="group" aria-label="Character"></div>
      <div class="cue-heading"><h2 id="cue-heading">Zal</h2><span id="cue-count"></span></div>
      <div class="cue-list" id="cue-list"></div>
    </aside>
    <section class="viewer" aria-label="Animation preview">
      <div class="viewer-title">
        <div><h2 id="current-title">Zal · breathing</h2><div class="subtitle" id="current-meta"></div></div>
        <span id="origin">Nest cue</span>
      </div>
      <div class="stage"><canvas id="stage" width="960" height="720" aria-label="Character animation"></canvas></div>
      <div class="controls">
        <button id="previous" type="button" title="Previous cue" aria-label="Previous cue">‹</button>
        <button id="play" type="button" aria-label="Pause animation">Pause</button>
        <button id="next" type="button" title="Next cue" aria-label="Next cue">›</button>
        <button id="play-all" type="button">Play all</button>
        <input id="scrub" type="range" min="0" max="0" value="0" aria-label="Animation position">
        <output id="clock">0.00 / 0.00 s</output>
      </div>
      <div class="status">
        <label><input id="repeat" type="checkbox" checked> Repeat selected cue</label>
        <label>Speed <select id="speed"><option value="1">1×</option><option value="0.5">½×</option><option value="0.25">¼×</option></select></label>
        <span id="sequence-state" aria-live="polite"></span>
        <span><kbd>Space</kbd> play/pause · <kbd>←</kbd>/<kbd>→</kbd> previous/next</span>
      </div>
      <p class="note">The gold marks move at the stride speed. Watch each boot against a mark while it bears weight. The game controller supplies world movement.</p>
    </section>
  </main>
  <script id="gallery-data" type="application/json">${escapedManifest}</script>
  <script>
    const data = JSON.parse(document.getElementById('gallery-data').textContent);
    const actorOrder = ['zal', 'simorgh', 'sepidak'];
    const actorLabels = { zal: 'Zal', simorgh: 'Simorgh', sepidak: 'Sepidak' };
    const total = actorOrder.reduce((sum, name) => sum + data.actors[name].cues.length, 0);
    const canvas = document.getElementById('stage');
    const ctx = canvas.getContext('2d');
    const scrub = document.getElementById('scrub');
    let activeActor = 'zal';
    let activeIndex = 0;
    let sheets = [];
    let sheetKey = '';
    let playing = true;
    let playSequence = false;
    let sequenceIndex = 0;
    let startedAt = performance.now();
    let offsetSeconds = 0;
    let shownFrame = -1;
    let speed = 1;

    document.getElementById('total-count').textContent = total + ' cues';

    function currentCue() { return data.actors[activeActor].cues[activeIndex]; }
    function readable(value) { return value.replaceAll('_', ' ').replace(/\\b\\w/g, (letter) => letter.toUpperCase()); }
    function elapsedSeconds(now = performance.now()) {
      return offsetSeconds + (playing ? (now - startedAt) * speed / 1000 : 0);
    }
    function setPlayButton() {
      document.getElementById('play').textContent = playing ? 'Pause' : 'Play';
      document.getElementById('play').setAttribute('aria-label', playing ? 'Pause animation' : 'Play animation');
    }
    function cueButtonList() {
      const cues = data.actors[activeActor].cues;
      const list = document.getElementById('cue-list');
      list.replaceChildren();
      cues.forEach((cue, index) => {
        const button = document.createElement('button');
        button.type = 'button';
        button.className = 'cue';
        button.setAttribute('aria-current', index === activeIndex ? 'true' : 'false');
        const name = document.createElement('span');
        name.className = 'cue-name';
        name.textContent = readable(cue.name);
        const meta = document.createElement('span');
        meta.className = 'cue-meta';
        meta.textContent = cue.origin === 'Inherited' ? 'Inherited' : cue.duration.toFixed(1) + 's';
        button.append(name, meta);
        button.addEventListener('click', () => selectCue(activeActor, index));
        list.append(button);
      });
      document.getElementById('cue-heading').textContent = actorLabels[activeActor];
      document.getElementById('cue-count').textContent = cues.length + (cues.length === 1 ? ' cue' : ' cues');
    }
    function drawFrame(frameIndex) {
      const cue = currentCue();
      const sheet = sheets[Math.floor(frameIndex / cue.pageSize)];
      if (!sheet?.complete || !sheet.naturalWidth) return;
      const frameInPage = frameIndex % cue.pageSize;
      const sx = (frameInPage % cue.columns) * data.cell.width;
      const sy = Math.floor(frameInPage / cue.columns) * data.cell.height;
      ctx.clearRect(0, 0, canvas.width, canvas.height);
      ctx.drawImage(sheet, sx, sy, data.cell.width, data.cell.height, 0, 0, canvas.width, canvas.height);
    }
    function loadCurrentSheet() {
      const cue = currentCue();
      const key = activeActor + ':' + cue.name;
      if (key === sheetKey) return;
      sheetKey = key;
      ctx.clearRect(0, 0, canvas.width, canvas.height);
      sheets = cue.files.map(file => {
        const sheet = new Image();
        sheet.onload = () => { if (sheetKey === key) shownFrame = -1; };
        sheet.onerror = () => {
          if (sheetKey !== key) return;
          ctx.fillStyle = '#e8e4d8';
          ctx.font = '18px system-ui';
          ctx.fillText('Could not load ' + file, 24, 42);
        };
        sheet.src = ${JSON.stringify(framesDirectory)} + '/' + file;
        return sheet;
      });
    }
    function selectCue(actor, index, autoPlay = true) {

      playSequence = false;
      document.getElementById('play-all').textContent = 'Play all';
      document.getElementById('sequence-state').textContent = '';
      activeActor = actor;
      activeIndex = index;
      offsetSeconds = 0;
      startedAt = performance.now();
      playing = autoPlay;
      const cue = currentCue();
      shownFrame = -1;
      scrub.max = cue.frames - 1;
      scrub.value = 0;
      document.getElementById('current-title').textContent = actorLabels[actor] + ' · ' + readable(cue.name);
      document.getElementById('current-meta').textContent = cue.looped ? 'Looping motion' : 'One-shot cue · final pose held briefly';
      document.getElementById('origin').textContent = cue.origin;
      document.getElementById('origin').hidden = cue.origin !== 'Inherited';
      cueButtonList();
      loadCurrentSheet();
      setPlayButton();
      updateTabs();
    }
    function updateTabs() {
      document.querySelectorAll('.actor-tab').forEach(button => {
        button.setAttribute('aria-pressed', button.dataset.actor === activeActor ? 'true' : 'false');
      });
    }
    function stepCue(direction) {
      let actorIndex = actorOrder.indexOf(activeActor);
      let cueIndex = activeIndex + direction;
      while (cueIndex < 0) {
        actorIndex = (actorIndex + actorOrder.length - 1) % actorOrder.length;
        cueIndex = data.actors[actorOrder[actorIndex]].cues.length - 1;
      }
      while (cueIndex >= data.actors[actorOrder[actorIndex]].cues.length) {
        cueIndex = 0;
        actorIndex = (actorIndex + 1) % actorOrder.length;
      }
      selectCue(actorOrder[actorIndex], cueIndex);
    }
    const playlist = actorOrder.flatMap(actor => data.actors[actor].cues.map((_,index)=>[actor,index]));
    function playEntry(index) {
      selectCue(...playlist[index]);
      sequenceIndex = index;
      playSequence = true;
      document.getElementById('play-all').textContent = 'Stop all';
      document.getElementById('sequence-state').textContent = 'Cue ' + (index + 1) + ' of ' + total;
    }
    function startSequence() { playEntry(0); }
    function frameLoop(now) {
      const cue = currentCue();
      const elapsed = Math.max(0,elapsedSeconds(now));
      const repeat = playSequence || document.getElementById('repeat').checked;
      const cycles = playSequence ? Math.max(1,Math.ceil(2.2/cue.duration)) : 1;
      const finished = elapsed >= cue.duration * cycles;
      const time = repeat ? elapsed % cue.duration : Math.min(elapsed,cue.duration);
      const frame = Math.min(cue.frames - 1,Math.floor(time * cue.frames / cue.duration));
      if (frame !== shownFrame) { drawFrame(frame); shownFrame = frame; }
      scrub.value = frame;
      document.getElementById('clock').textContent = time.toFixed(2) + ' / ' + cue.duration.toFixed(2) + ' s';
      if (playing && finished && (!repeat || playSequence)) {
        if (playSequence && sequenceIndex+1 < total) playEntry(sequenceIndex+1);
        else {
          if (playSequence) document.getElementById('sequence-state').textContent = 'Finished all ' + total + ' cues';
          playSequence = false;
          playing = false;
          offsetSeconds = cue.duration;
          document.getElementById('play-all').textContent = 'Play all';
          setPlayButton();
        }
      }
      requestAnimationFrame(frameLoop);
    }

    actorOrder.forEach(actor => {
      const button = document.createElement('button');
      button.type = 'button';
      button.className = 'actor-tab';
      button.dataset.actor = actor;
      button.textContent = actorLabels[actor] + ' · ' + data.actors[actor].cues.length;
      button.setAttribute('aria-pressed', 'false');
      button.addEventListener('click', () => selectCue(actor, 0));
      document.getElementById('actor-tabs').append(button);
    });
    document.getElementById('previous').addEventListener('click', () => stepCue(-1));
    document.getElementById('next').addEventListener('click', () => stepCue(1));
    document.getElementById('play').addEventListener('click', () => {
      if (playSequence) {

        playSequence = false;
        document.getElementById('play-all').textContent = 'Play all';
        document.getElementById('sequence-state').textContent = 'Sequence stopped';
      }
      if (playing) { offsetSeconds = elapsedSeconds(); playing = false; }
      else { if (offsetSeconds >= currentCue().duration) offsetSeconds = 0; startedAt = performance.now(); playing = true; }
      setPlayButton();
    });
    document.getElementById('play-all').addEventListener('click', () => {
      if (playSequence) {

        playSequence = false;
        playing = false;
        document.getElementById('play-all').textContent = 'Play all';
        document.getElementById('sequence-state').textContent = 'Sequence stopped';
        setPlayButton();
      } else startSequence();
    });
    scrub.addEventListener('input', () => {
      if (playSequence) {

        playSequence = false;
        document.getElementById('play-all').textContent = 'Play all';
        document.getElementById('sequence-state').textContent = '';
      }
      playing = false;
      offsetSeconds = Number(scrub.value) * currentCue().duration / currentCue().frames;
      startedAt = performance.now();
      shownFrame = -1;
      drawFrame(Number(scrub.value));
      setPlayButton();
    });
    window.addEventListener('keydown', event => {
      if (event.target instanceof HTMLInputElement || event.target instanceof HTMLButtonElement) return;
      if (event.code === 'Space') { event.preventDefault(); document.getElementById('play').click(); }
      if (event.code === 'ArrowLeft') stepCue(-1);
      if (event.code === 'ArrowRight') stepCue(1);
    });
    document.getElementById('speed').onchange = event => {
      offsetSeconds = elapsedSeconds();
      startedAt = performance.now();
      speed = Number(event.target.value);
    };
    const [requestedActor, requestedCue] = location.hash.slice(1).split('/');
    const requestedIndex = data.actors[requestedActor]?.cues?.findIndex(cue => cue.name === requestedCue) ?? -1;
    if (requestedIndex >= 0) selectCue(requestedActor, requestedIndex);
    else selectCue('zal', 1);
    requestAnimationFrame(frameLoop);
  </script>
</body>
</html>
`;

await writeFile(path.join(here, "index.html"), html, "utf8");
console.log(`Built offline review gallery with ${JSON.parse(manifest).actors.zal.cues.length + JSON.parse(manifest).actors.simorgh.cues.length + JSON.parse(manifest).actors.sepidak.cues.length} animation cues.`);
