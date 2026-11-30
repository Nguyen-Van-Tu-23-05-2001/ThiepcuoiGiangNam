$htmlFile = 'C:\Users\91850285\.gemini\antigravity\scratch\wedding-invitation\index.html'
$content = [System.IO.File]::ReadAllText($htmlFile, [System.Text.Encoding]::UTF8)

$pos = $content.IndexOf('REAL-TIME INTERACTIVE WISHES')
if ($pos -ge 0) {
    $scriptStart = $content.LastIndexOf('<script', $pos)
    $scriptEnd = $content.IndexOf('</script>', $pos) + 9
    $oldScript = $content.Substring($scriptStart, $scriptEnd - $scriptStart)

    $newScript = @"
<script>
(function() {
    /* =====================================================
       REAL-TIME INTERACTIVE WISHES & NATIVE POPUP HANDLER
    ===================================================== */
    var STORAGE_KEY = 'wedding_wishes_saved';

    function getListElement() {
        return document.getElementById('jmii-list');
    }

    function getSavedWishes() {
        try {
            var raw = localStorage.getItem(STORAGE_KEY);
            return raw ? JSON.parse(raw) : [];
        } catch(e) {
            return [];
        }
    }

    function saveWishes(wishes) {
        try {
            localStorage.setItem(STORAGE_KEY, JSON.stringify(wishes));
        } catch(e) {}
    }

    function renderWishes() {
        var list = getListElement();
        if (!list) return;

        var wishes = getSavedWishes();
        list.innerHTML = '';

        if (!wishes || wishes.length === 0) {
            list.innerHTML = '<div class="jmii-loading" style="padding: 35px 15px; font-style: italic; opacity: 0.75; line-height: 1.8;">' +
                             'Chưa có lời chúc nào.<br>Hãy là người đầu tiên gửi lời chúc đến cô dâu &amp; chú rể ở form phía trên nhé! 💌' +
                             '</div>';
            return;
        }

        wishes.forEach(function(w) {
            var item = document.createElement('div');
            item.className = 'jmii-wish';
            item.style.animation = 'fadeInUp 0.5s ease';

            var nameEl = document.createElement('div');
            nameEl.className = 'jmii-name';
            nameEl.textContent = w.name;

            var msgEl = document.createElement('div');
            msgEl.className = 'jmii-message';
            msgEl.textContent = w.message;

            item.appendChild(nameEl);
            item.appendChild(msgEl);
            list.appendChild(item);
        });
    }

    function showThankYouPopup() {
        // Method 1: LadiPage native API
        try {
            if (window.ladi && typeof window.ladi === 'function') {
                window.ladi('POPUP1').show();
                return;
            }
        } catch(err) {
            console.log('LadiPage show popup fallback', err);
        }

        // Method 2: DOM direct display
        var p = document.getElementById('POPUP1');
        var b = document.getElementById('backdrop-popup');
        if (p) {
            p.style.display = 'block';
            p.style.visibility = 'visible';
            p.style.opacity = '1';
            p.style.zIndex = '90000060';
        }
        if (b) {
            b.style.display = 'block';
            b.style.visibility = 'visible';
            b.style.opacity = '1';
            b.style.zIndex = '90000050';
        }
    }

    function closeThankYouPopup() {
        try {
            if (window.ladi && typeof window.ladi === 'function') {
                window.ladi('POPUP1').hide();
            }
        } catch(err) {}
        var p = document.getElementById('POPUP1');
        var b = document.getElementById('backdrop-popup');
        if (p) p.style.display = 'none';
        if (b) b.style.display = 'none';
    }

    function addWish(name, message) {
        if (!name || !message) return;
        var wishes = getSavedWishes();
        wishes.unshift({
            name: name,
            message: message,
            time: Date.now()
        });
        saveWishes(wishes);
        renderWishes();

        // 1. Show the beautiful native POPUP1 card ("Cảm ơn bạn đã dành thời gian phản hồi...")
        showThankYouPopup();

        // 2. Smooth scroll down to YOUR WISHES so guest sees their message
        setTimeout(function() {
            var sec8 = document.getElementById('SECTION8');
            if (sec8) {
                sec8.scrollIntoView({ behavior: 'smooth' });
            }
        }, 1500);
    }

    function initFormHandler() {
        var form = document.querySelector('#FORM2 form');
        var btn = document.getElementById('BUTTON2');

        // Setup click to close popup
        var popup1 = document.getElementById('POPUP1');
        var backdrop = document.getElementById('backdrop-popup');
        if (popup1) {
            popup1.addEventListener('click', function(e) {
                // If clicked close or on popup
                closeThankYouPopup();
            });
        }
        if (backdrop) {
            backdrop.addEventListener('click', function() {
                closeThankYouPopup();
            });
        }

        function handleSend(e) {
            if (e) {
                e.preventDefault();
                e.stopPropagation();
            }

            var nameInput = document.querySelector('#FORM2 input[name="name"]');
            var msgInput = document.querySelector('#FORM2 textarea[name="message"]');

            var nameVal = nameInput ? nameInput.value.trim() : '';
            var msgVal = msgInput ? msgInput.value.trim() : '';

            if (!nameVal) {
                if (nameInput) {
                    nameInput.focus();
                    nameInput.style.borderColor = '#c0392b';
                    setTimeout(function() { nameInput.style.borderColor = ''; }, 2000);
                }
                return false;
            }

            if (!msgVal) {
                if (msgInput) {
                    msgInput.focus();
                    msgInput.style.borderColor = '#c0392b';
                    setTimeout(function() { msgInput.style.borderColor = ''; }, 2000);
                }
                return false;
            }

            addWish(nameVal, msgVal);

            // Clear inputs
            if (nameInput) nameInput.value = '';
            if (msgInput) msgInput.value = '';
            return false;
        }

        if (form) {
            form.addEventListener('submit', handleSend);
        }

        if (btn) {
            btn.addEventListener('click', function(e) {
                handleSend(e);
            });
        }
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', function() {
            renderWishes();
            initFormHandler();
        });
    } else {
        renderWishes();
        initFormHandler();
    }
})();
</script>
"@

    $content = $content.Replace($oldScript, $newScript)
    [System.IO.File]::WriteAllText($htmlFile, $content, [System.Text.Encoding]::UTF8)
    Write-Host "Replaced alert with native POPUP1 successfully!"
} else {
    Write-Host "Could not find script block"
}
