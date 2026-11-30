$htmlFile = 'C:\Users\91850285\.gemini\antigravity\scratch\wedding-invitation\index.html'
$content = [System.IO.File]::ReadAllText($htmlFile, [System.Text.Encoding]::UTF8)

$envelopeHtml = @"
<!-- ============================================== -->
<!-- INTERACTIVE 3D ENVELOPE OPENING CURTAIN -->
<!-- ============================================== -->
<style id="envelope-opening-styles">
  #envelope-overlay {
    position: fixed;
    top: 0;
    left: 0;
    width: 100vw;
    height: 100vh;
    background: radial-gradient(circle at center, #faf7f2 0%, #ebe3d5 100%);
    z-index: 9999999;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    overflow: hidden;
    transition: opacity 0.9s cubic-bezier(0.4, 0, 0.2, 1), visibility 0.9s;
  }
  #envelope-overlay.opened {
    opacity: 0;
    visibility: hidden;
    pointer-events: none;
  }
  .env-container {
    perspective: 1200px;
    display: flex;
    flex-direction: column;
    align-items: center;
    cursor: pointer;
    user-select: none;
    -webkit-tap-highlight-color: transparent;
    padding: 20px;
    width: 100%;
    max-width: 420px;
  }
  .env-header {
    text-align: center;
    margin-bottom: 28px;
    animation: envFadeDown 1s ease forwards;
  }
  .env-sub {
    font-family: 'Montserrat', sans-serif;
    font-size: 11px;
    font-weight: 600;
    letter-spacing: 5px;
    text-transform: uppercase;
    color: #52613e;
    margin-bottom: 8px;
    opacity: 0.85;
  }
  .env-title {
    font-family: 'Alex Brush', cursive;
    font-size: 44px;
    color: #44621c;
    line-height: 1.2;
    text-shadow: 0 1px 2px rgba(0,0,0,0.06);
  }
  .env-date-badge {
    font-family: 'Cormorant Garamond', serif;
    font-size: 15px;
    font-style: italic;
    color: #687955;
    letter-spacing: 2px;
    margin-top: 5px;
  }
  
  /* 3D ENVELOPE BOX */
  .env-box {
    position: relative;
    width: 330px;
    height: 220px;
    background: #e8e1d5;
    border-radius: 6px;
    box-shadow: 0 16px 40px rgba(0,0,0,0.18), 0 2px 6px rgba(0,0,0,0.08);
  }
  
  /* Inside Invitation Card */
  .env-inner-card {
    position: absolute;
    top: 10px;
    left: 15px;
    width: 300px;
    height: 200px;
    background: #faf8f4;
    border: 1.5px dashed #cfc6b5;
    border-radius: 6px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 15px;
    box-sizing: border-box;
    z-index: 2;
    transform: translateY(0);
    transition: transform 1.1s cubic-bezier(0.2, 0.85, 0.3, 1), box-shadow 1.1s ease;
  }
  .env-box.open .env-inner-card {
    transform: translateY(-135px);
    box-shadow: 0 12px 30px rgba(0,0,0,0.18);
  }
  .card-std {
    font-family: 'Montserrat', sans-serif;
    font-size: 9px;
    font-weight: 600;
    letter-spacing: 3px;
    color: #52613e;
    text-transform: uppercase;
    margin-bottom: 6px;
  }
  .card-names {
    font-family: 'Alex Brush', cursive;
    font-size: 34px;
    color: #44621c;
    line-height: 1.2;
    margin-bottom: 8px;
  }
  .card-details {
    font-family: 'Cormorant Garamond', serif;
    font-size: 13px;
    color: #3e4a32;
    font-style: italic;
    line-height: 1.4;
  }

  /* FRONT POCKETS */
  .env-pocket-left {
    position: absolute;
    bottom: 0;
    left: 0;
    width: 100%;
    height: 100%;
    clip-path: polygon(0 0, 50% 50%, 0 100%);
    background: #dfd7c9;
    border-radius: 6px 0 0 6px;
    z-index: 3;
  }
  .env-pocket-right {
    position: absolute;
    bottom: 0;
    right: 0;
    width: 100%;
    height: 100%;
    clip-path: polygon(100% 0, 50% 50%, 100% 100%);
    background: #dfd7c9;
    border-radius: 0 6px 6px 0;
    z-index: 3;
  }
  .env-pocket-bottom {
    position: absolute;
    bottom: 0;
    left: 0;
    width: 100%;
    height: 100%;
    clip-path: polygon(0 100%, 50% 46%, 100% 100%);
    background: linear-gradient(180deg, #ede7db 0%, #e3dbcd 100%);
    border-radius: 0 0 6px 6px;
    z-index: 4;
    box-shadow: inset 0 1px 2px rgba(255,255,255,0.4);
  }

  /* 3D ROTATING TOP FLAP */
  .env-top-flap {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 120px;
    clip-path: polygon(0 0, 100% 0, 50% 100%);
    background: linear-gradient(180deg, #efe8dc 0%, #e0d7c7 100%);
    transform-origin: top center;
    transform: rotateX(0deg);
    transition: transform 0.85s cubic-bezier(0.4, 0, 0.2, 1), z-index 0.2s 0.35s;
    z-index: 5;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
  }
  .env-box.open .env-top-flap {
    transform: rotateX(180deg);
    z-index: 1;
  }

  /* WAX SEAL (CON DẤU SÁP) */
  .env-wax-seal {
    position: absolute;
    top: 96px;
    left: 50%;
    transform: translateX(-50%);
    width: 50px;
    height: 50px;
    background: radial-gradient(circle at 35% 35%, #5a6e3d, #364522 75%);
    border-radius: 50%;
    box-shadow: 0 4px 12px rgba(0,0,0,0.25), inset 0 1px 2px rgba(255,255,255,0.3);
    display: flex;
    align-items: center;
    justify-content: center;
    z-index: 6;
    transition: transform 0.4s ease, opacity 0.4s ease;
  }
  .env-seal-flower {
    font-family: 'Alex Brush', cursive;
    color: rgba(255,255,255,0.85);
    font-size: 20px;
    font-weight: bold;
    user-select: none;
  }
  .env-box.open .env-wax-seal {
    transform: translateX(-50%) scale(1.4);
    opacity: 0;
    pointer-events: none;
  }
  
  /* Pulse glow around seal */
  .env-seal-ring {
    position: absolute;
    width: 66px;
    height: 66px;
    border-radius: 50%;
    border: 2px solid rgba(82, 97, 62, 0.45);
    animation: envRingPulse 1.8s infinite ease-out;
  }
  @keyframes envRingPulse {
    0% { transform: scale(0.85); opacity: 0.8; }
    50% { transform: scale(1.25); opacity: 0.2; }
    100% { transform: scale(1.45); opacity: 0; }
  }

  /* TAP PROMPT */
  .env-tap-hint {
    margin-top: 32px;
    display: inline-flex;
    align-items: center;
    gap: 8px;
    background: rgba(255,255,255,0.9);
    padding: 10px 24px;
    border-radius: 30px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.06);
    border: 1px solid #d4cfc3;
    animation: envBounce 2s infinite ease-in-out;
  }
  .env-tap-text {
    font-family: 'Montserrat', sans-serif;
    font-size: 12px;
    font-weight: 600;
    letter-spacing: 1.5px;
    text-transform: uppercase;
    color: #44621c;
  }
  .env-tap-icon {
    font-size: 16px;
  }
  @keyframes envBounce {
    0%, 100% { transform: translateY(0); }
    50% { transform: translateY(-6px); }
  }
  @keyframes envFadeDown {
    from { opacity: 0; transform: translateY(-20px); }
    to { opacity: 1; transform: translateY(0); }
  }
  
  /* REPLAY BUTTON ON TOP CORNER */
  #btn-replay-envelope {
    position: fixed;
    top: 15px;
    right: 15px;
    background: rgba(255,255,255,0.9);
    border: 1px solid #c9c0b0;
    border-radius: 20px;
    padding: 6px 14px;
    font-family: 'Montserrat', sans-serif;
    font-size: 11px;
    font-weight: 600;
    color: #44621c;
    z-index: 99999;
    cursor: pointer;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
    backdrop-filter: blur(4px);
    transition: all 0.2s ease;
    display: none;
    align-items: center;
    gap: 5px;
  }
  #btn-replay-envelope:hover {
    background: #44621c;
    color: white;
    border-color: #44621c;
  }
</style>

<div id="envelope-overlay">
  <div class="env-container" id="envContainer">
    <div class="env-header">
      <div class="env-sub">SAVE THE DATE</div>
      <div class="env-title">Thanh Thảo &amp; Việt Dũng</div>
      <div class="env-date-badge">28 Tháng 11 Năm 2026</div>
    </div>
    
    <div class="env-box" id="envBox">
      <!-- Invitation Card Inside -->
      <div class="env-inner-card" id="envCard">
        <div class="card-std">SAVE THE DATE</div>
        <div class="card-names">Thanh Thảo<br>&amp; Việt Dũng</div>
        <div class="card-details">
          16:00 &bull; Thứ Bảy &bull; 28.11.2026<br>
          Tổ dân phố Phúc Long, Bắc Ninh
        </div>
      </div>
      
      <!-- Front pocket segments -->
      <div class="env-pocket-left"></div>
      <div class="env-pocket-right"></div>
      <div class="env-pocket-bottom"></div>
      
      <!-- 3D Top Flap -->
      <div class="env-top-flap" id="envFlap"></div>
      
      <!-- Wax Seal -->
      <div class="env-wax-seal" id="envSeal">
        <div class="env-seal-ring"></div>
        <span class="env-seal-flower">❀</span>
      </div>
    </div>
    
    <div class="env-tap-hint">
      <span class="env-tap-icon">✉️</span>
      <span class="env-tap-text">Chạm vào phong bì để mở thiệp</span>
    </div>
  </div>
</div>

<button id="btn-replay-envelope" title="Xem lại hiệu ứng mở bì thư">
  <span>✉️</span> Mở lại bì thư
</button>

<script id="envelope-opening-script">
(function() {
  var overlay = document.getElementById('envelope-overlay');
  var box = document.getElementById('envBox');
  var replayBtn = document.getElementById('btn-replay-envelope');
  var isOpened = false;

  function openEnvelope() {
    if (isOpened) return;
    isOpened = true;

    // 1. Trigger flap fold & card slide
    box.classList.add('open');

    // 2. Play wedding audio automatically on user gesture
    try {
      var toggleBtn = document.getElementById("music-toggle");
      if (toggleBtn && typeof toggleBtn.click === "function") {
        if (!toggleBtn.classList.contains("playing")) {
          toggleBtn.click();
        }
      }
    } catch (e) {
      console.log("Audio play on envelope open:", e);
    }

    // 3. Fade out overlay to reveal full invitation
    setTimeout(function() {
      overlay.classList.add('opened');
      if (replayBtn) replayBtn.style.display = 'flex';
      
      // Trigger section 1 animations
      if (window.LadiPageScript && typeof window.LadiPageScript.runEventScroll === 'function') {
        window.LadiPageScript.runEventScroll();
      }
    }, 2200);
  }

  function replayEnvelope() {
    isOpened = false;
    overlay.classList.remove('opened');
    box.classList.remove('open');
  }

  if (overlay) {
    overlay.addEventListener('click', function(e) {
      openEnvelope();
    });
  }

  if (replayBtn) {
    replayBtn.addEventListener('click', function(e) {
      e.stopPropagation();
      replayEnvelope();
    });
  }
})();
</script>
"@

$target = '<body class="lazyload">'
$replacement = '<body class="lazyload">' + "`n" + $envelopeHtml

$newContent = $content.Replace($target, $replacement)
[System.IO.File]::WriteAllText($htmlFile, $newContent, [System.Text.Encoding]::UTF8)
Write-Host "Injected 3D Envelope successfully!"
