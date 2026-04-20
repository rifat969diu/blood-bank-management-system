$urls = @('https://repo1.maven.org/maven2/mysql/mysql-connector-j/8.1.0/mysql-connector-j-8.1.0.jar','https://repo1.maven.org/maven2/net/sf/jcalendar/jcalendar/1.4/jcalendar-1.4.jar','https://repo1.maven.org/maven2/net/sourceforge/rs2xml/rs2xml/1.0.0/rs2xml-1.0.0.jar')
foreach ($u in $urls) {
    try {
        $r = Invoke-WebRequest -Uri $u -Method Head -UseBasicParsing -TimeoutSec 30
        Write-Output "$u -> $($r.StatusCode)"
    } catch {
        Write-Output "$u -> FAILED"
    }
}
