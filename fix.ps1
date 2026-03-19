$files = Get-ChildItem -Filter *.html
foreach ($file in $files) {
    $content = Get-Content -Raw -Path $file.FullName
    
    # 1. Remove old whatsapp links
    $content = [regex]::Replace($content, '(?s)<a href="https://wa\.me/923001234567"[^>]*class="social-wa".*?</a>\s*', '')
    
    # 2. Replace email
    $content = $content.Replace('hello@aiagency.com', 'ansaarglobal.export@gmail.com')
    
    # 3. Replace phone number
    $content = $content.Replace('+92 300 1234567', '+92 340 1350380')
    
    # 4. Replace email icon (small one in footer)
    $smallOld = '<i class="ri-mail-line" style="color: var(--primary-color);"></i>'
    $smallNew = '<i class="ri-mail-send-fill" style="color: #fff; background: linear-gradient(135deg, #3b82f6, #8b5cf6); padding: 5px; border-radius: 50%; font-size: 1.1rem; box-shadow: 0 2px 8px rgba(59,130,246,0.4);"></i>'
    $content = $content.Replace($smallOld, $smallNew)
    
    # 5. For contact.html specifically
    $contactWAOld = '<a href="https://wa.me/923001234567" target="_blank"'
    $contactWANew = '<a href="https://wa.me/923401350380" target="_blank"'
    $content = $content.Replace($contactWAOld, $contactWANew)
    
    Set-Content -Path $file.FullName -Value $content -NoNewline
}
