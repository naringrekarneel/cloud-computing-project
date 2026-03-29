$idx = "c:\cloudcomputingproject\NeelsCloudVault\index.html"
$rep = "c:\cloudcomputingproject\NeelsCloudVault\Project_Report.md"

$t = Get-Content $idx -Raw
$t = $t -replace 'Neels CloudVault', 'KnockVault'
$t = $t -replace 'neelscloudvault\.local', 'knockvault.com'
$t = $t -replace 'Neels', 'Knock'
$t = $t -replace '<a href="#" class="btn btn-outline" target="_blank" rel="noopener noreferrer">View</a>\s*<a href="#" class="btn btn-action" download>Download</a>', '<a href="https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf" class="btn btn-outline" target="_blank" rel="noopener noreferrer">View PDF</a><a href="https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf" class="btn btn-action" download>Download</a>'
$t = $t -replace '<a href="#" class="btn btn-outline" target="_blank" rel="noopener noreferrer">Open</a>\s*<a href="#" class="btn btn-action" download>Download</a>', '<a href="https://images.unsplash.com/photo-1624969862293-b749659ccc4e?auto=format&fit=crop&w=800&q=80" class="btn btn-outline" target="_blank" rel="noopener noreferrer">Open Image</a><a href="https://images.unsplash.com/photo-1624969862293-b749659ccc4e?auto=format&fit=crop&w=800&q=80" class="btn btn-action" download>Download</a>'
$t = $t -replace '<a href="#" class="btn btn-action btn-full" download>Download Only</a>', '<a href="https://calibre-ebook.com/downloads/demos/demo.docx" class="btn btn-action btn-full" download>Download DOCX Sample</a>'
Set-Content -Path $idx -Value $t

$rt = Get-Content $rep -Raw
$rt = $rt -replace 'Neels CloudVault', 'KnockVault'
$rt = $rt -replace 'neels-cloudvault', 'knockvault'
$rt = $rt -replace 'Neels', 'Knock'
Set-Content -Path $rep -Value $rt

Rename-Item -Path "c:\cloudcomputingproject\NeelsCloudVault" -NewName "KnockVault"
