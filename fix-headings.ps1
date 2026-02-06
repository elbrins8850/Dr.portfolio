# Script to fix heading formatting in all index.html files
# Moves ez-toc-section-end span to the same line as the heading closing tag

$baseDir = "p:\mahmoued\frontend\projects\templets\project-dr-omar\Home"
$files = Get-ChildItem -Path $baseDir -Recurse -Name "index.html" | Where-Object { $_ -notmatch "^\\\\" }

$filesToProcess = @(
    "جلطات القلب\index.html",
    "جلطة الاوردة العميقة\index.html",
    "الذبحة الصدرية\index.html",
    "الذبذبة الاذنية\index.html",
    "امراض صمامات القلب\index.html",
    "تضخم عضلة القلب\index.html",
    "التاهيل\التأهيل-بعد-عملية-القلب-المفتوح\index.html",
    "التاهيل\القسطرة-القلبية-2\index.html",
    "التاهيل\افضل-دكتور-قلب-في-مصر-الجديدة\index.html"
)

foreach ($file in $filesToProcess) {
    $fullPath = Join-Path $baseDir $file
    if (Test-Path $fullPath) {
        Write-Host "Processing: $fullPath"
        $content = Get-Content $fullPath -Raw
        
        # Pattern to find: h2 or h3 or h4 with span containing ez-toc-section-end on separate line
        # Replace with: moving ez-toc-section-end to same line as closing tag
        
        # Pattern for h2, h3, h4 with line break before ez-toc-section-end
        $pattern = '<(h[234])[^>]*>\s*<span class="ez-toc-section"[^>]*></span>\s*<span\s*(?:style[^>]*)?>([^<]*)</span>\s*<span\s*class="ez-toc-section-end"></span>\s*</\1>'
        
        $replacement = '<$1><span class="ez-toc-section"></span><span style="">$2</span><span class="ez-toc-section-end"></$1>'
        
        # More specific pattern - look for line breaks after > in spans
        $pattern2 = '(</span>)\s+\n\s+<span\s+class="ez-toc-section-end"></span>'
        $replacement2 = '$1<span class="ez-toc-section-end"></span>'
        
        if ($content -match $pattern2) {
            $newContent = $content -replace $pattern2, $replacement2
            Set-Content $fullPath -Value $newContent -Encoding UTF8
            Write-Host "Updated: $file"
        } else {
            Write-Host "No matches found in: $file"
        }
    } else {
        Write-Host "File not found: $fullPath"
    }
}

Write-Host "Done!"
