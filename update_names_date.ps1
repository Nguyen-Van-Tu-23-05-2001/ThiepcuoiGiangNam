$htmlFile = 'C:\Users\91850285\.gemini\antigravity\scratch\wedding-invitation\index.html'
$content = [System.IO.File]::ReadAllText($htmlFile, [System.Text.Encoding]::UTF8)

# 1. Names: Thị Giang & Văn Nam
$content = $content.Replace('<title>Thanh Thảo &#38; Việt Dũng</title>', '<title>Thị Giang &#38; Văn Nam</title>')
$content = $content.Replace('content="Thanh Thảo &#38; Việt Dũng"', 'content="Thị Giang &#38; Văn Nam"')
$content = $content.Replace('<h3 class=''ladi-headline''    >Thanh Thảo</h3>', '<h3 class=''ladi-headline''    >Thị Giang</h3>')
$content = $content.Replace('<h3 class=''ladi-headline''    >Việt&nbsp; Dũng</h3>', '<h3 class=''ladi-headline''    >Văn&nbsp; Nam</h3>')
$content = $content.Replace('>việt dũng</p>', '>văn nam</p>')
$content = $content.Replace('>thanh thảo</p>', '>thị giang</p>')
$content = $content.Replace('>Hoàng Thị Thảo</h3>', '>Thị Giang</h3>')

# 2. Hero Envelope Date (20 / 12 / 2026)
# HEADLINE4: 28 -> 20
$content = $content.Replace('id="HEADLINE4" class=''ladi-element ladi-animation-hidden''><p class=''ladi-headline''    >28<br></p>', 'id="HEADLINE4" class=''ladi-element ladi-animation-hidden''><p class=''ladi-headline''    >20<br></p>')
# HEADLINE5: 11 -> 12
$content = $content.Replace('id="HEADLINE5" class=''ladi-element ladi-animation-hidden''><p class=''ladi-headline''    >11<br></p>', 'id="HEADLINE5" class=''ladi-element ladi-animation-hidden''><p class=''ladi-headline''    >12<br></p>')

# 3. Formal Invitation Date (16:00, chủ nhật - 20 tháng 12 năm 2026 - Tức ngày 12 tháng 11 năm Bính Ngọ)
$content = $content.Replace('16:00, thứ bảy', '16:00, chủ nhật')
$content = $content.Replace('id="HEADLINE27" class=''ladi-element ladi-animation-hidden''><p class=''ladi-headline''    >28</p>', 'id="HEADLINE27" class=''ladi-element ladi-animation-hidden''><p class=''ladi-headline''    >20</p>')
$content = $content.Replace('id="HEADLINE28" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >tháng 11<br></p>', 'id="HEADLINE28" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >tháng 12<br></p>')
$content = $content.Replace('( Tức ngày 20 tháng 10 năm Bính Ngọ )', '( Tức ngày 12 tháng 11 năm Bính Ngọ )')

# 4. Calendar Section (SECTION5)
# Month title: tháng 11 -> tháng 12
$content = $content.Replace('id="HEADLINE41" class=''ladi-element ladi-animation-hidden''><p class=''ladi-headline''    >tháng 11</p>', 'id="HEADLINE41" class=''ladi-element ladi-animation-hidden''><p class=''ladi-headline''    >tháng 12</p>')

# Days of the week containing Dec 20, 2026 (Mon 14 -> Sun 20)
$content = $content.Replace('id="HEADLINE46" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >23<br></p>', 'id="HEADLINE46" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >14<br></p>')
$content = $content.Replace('id="HEADLINE47" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >24<br></p>', 'id="HEADLINE47" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >15<br></p>')
$content = $content.Replace('id="HEADLINE48" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >25</p>', 'id="HEADLINE48" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >16</p>')
$content = $content.Replace('id="HEADLINE42" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >26<br></p>', 'id="HEADLINE42" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >17<br></p>')
$content = $content.Replace('id="HEADLINE43" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >27<br></p>', 'id="HEADLINE43" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >18<br></p>')
$content = $content.Replace('id="HEADLINE44" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >28</p>', 'id="HEADLINE44" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >19</p>')
$content = $content.Replace('id="HEADLINE45" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >29<br></p>', 'id="HEADLINE45" class=''ladi-element''><p class=''ladi-headline ladi-transition''    >20<br></p>')

# Move heart icon IMAGE23 to Sunday (20th)
$content = $content.Replace('#IMAGE23{width: 33.3849px; height: 66px;top: 163.2px; left: 292.854px;}', '#IMAGE23{width: 33.3849px; height: 66px;top: 163.2px; left: 345.37px;}')

# 5. Countdown Timer (Target date: 2026-12-20 00:00:00 -> 1797699600000)
$content = $content.Replace('"bT":1795798800000', '"bT":1797699600000')

[System.IO.File]::WriteAllText($htmlFile, $content, [System.Text.Encoding]::UTF8)
Write-Host "Replaced couple names and wedding date successfully!"
