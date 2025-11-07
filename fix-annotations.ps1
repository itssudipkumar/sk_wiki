# Fix all @WebServlet annotations

# Fix ArticleServlet
$content = Get-Content "src\main\java\edu\mp\wiki\controller\ArticleServlet.java" -Raw
$content = $content -replace "import javax\.servlet\.annotation\.WebServlet;`r?`n", ""
$content = $content -replace "@WebServlet\(`"/articles`"\)`r?`n", ""
Set-Content "src\main\java\edu\mp\wiki\controller\ArticleServlet.java" $content

# Fix CategoryServlet  
$content = Get-Content "src\main\java\edu\mp\wiki\controller\CategoryServlet.java" -Raw
$content = $content -replace "import javax\.servlet\.annotation\.WebServlet;`r?`n", ""
$content = $content -replace "@WebServlet\(`"/categories`"\)`r?`n", ""
Set-Content "src\main\java\edu\mp\wiki\controller\CategoryServlet.java" $content

# Fix DatabaseTestServlet
$content = Get-Content "src\main\java\edu\mp\wiki\controller\DatabaseTestServlet.java" -Raw
$content = $content -replace "import javax\.servlet\.annotation\.WebServlet;`r?`n", ""
$content = $content -replace "@WebServlet\(`"/admin/db-test`"\)`r?`n", ""
Set-Content "src\main\java\edu\mp\wiki\controller\DatabaseTestServlet.java" $content

# Fix ArticleManagementServlet
$content = Get-Content "src\main\java\edu\mp\wiki\controller\ArticleManagementServlet.java" -Raw
$content = $content -replace "import javax\.servlet\.annotation\.WebServlet;`r?`n", ""
$content = $content -replace "@WebServlet\(`"/admin/articles`"\)`r?`n", ""
Set-Content "src\main\java\edu\mp\wiki\controller\ArticleManagementServlet.java" $content

Write-Host "All @WebServlet annotations removed!" -ForegroundColor Green