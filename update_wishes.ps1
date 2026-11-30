$htmlFile = 'C:\Users\91850285\.gemini\antigravity\scratch\wedding-invitation\index.html'
$content = [System.IO.File]::ReadAllText($htmlFile, [System.Text.Encoding]::UTF8)

# 1. Unhide SECTION8
$content = $content.Replace('<style>#SECTION8 { display: none !important; }</style>', '')

# 2. Find and replace the JMII script at bottom
$pos = $content.IndexOf('JMII WEDDING WISHES')
if ($pos -ge 0) {
    $scriptStart = $content.LastIndexOf('<script', $pos)
    $scriptEnd = $content.IndexOf('</script>', $pos) + 9
    $oldScript = $content.Substring($scriptStart, $scriptEnd - $scriptStart)

    $newScript = @"
<script>
(function() {
    /* =====================================================
       REAL-TIME INTERACTIVE WISHES & RSVP HANDLER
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

        // Show success notification
        alert('🎉 Cảm ơn bạn ' + name + ' đã gửi lời chúc! Lời chúc của bạn đã xuất hiện ở phần bên dưới. 💕');

        // Smooth scroll to YOUR WISHES
        setTimeout(function() {
            var sec8 = document.getElementById('SECTION8');
            if (sec8) {
                sec8.scrollIntoView({ behavior: 'smooth' });
            }
        }, 300);
    }

    function initFormHandler() {
        var form = document.querySelector('#FORM2 form');
        var btn = document.getElementById('BUTTON2');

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
                alert('Vui lòng nhập tên của bạn trước khi gửi lời chúc!');
                if (nameInput) nameInput.focus();
                return false;
            }

            if (!msgVal) {
                alert('Vui lòng nhập lời chúc của bạn!');
                if (msgInput) msgInput.focus();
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
    Write-Host "Updated wishes system successfully!"
} else {
    Write-Host "Could not find JMII script"
}
