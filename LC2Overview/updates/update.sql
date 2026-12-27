SELECT '<h1>SQL SCRIPT IS RUNNING</h1>';
SELECT '<h5>Init sql script v.0.0.1</h5>';
--DELETE FROM importscripts;
-- SELECT '<h5>INSERT import script</h5>';
-- SELECT '<h4>SET CLEAR</h4>';
-- INSERT OR REPLACE INTO applications VALUES(1,'sqlite','SQLite3','SQLite3','Anwendungen','archive','▣','1.0.0','1.0.1','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/SQLite.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/SQLite.json','archives/lc2-demo-app-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\sqlite','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2-demo-app","archive":"lc2-demo-app-1.0.0.zip"}','2026-12-23T07:40:33.865Z','2026-12-23T07:40:34.640Z','2026-12-19T19:41:06.988Z','2026-12-23T07:40:34.640Z');
-- INSERT OR REPLACE INTO applications VALUES(3,'sqlite3','SQLite3','SQLite3','Anwendungen','archive','▣','1.0.0','1.0.1','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/SQLite.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/SQLite.json','archives/lc2-demo-app-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\sqlite','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2-demo-app","archive":"lc2-demo-app-1.0.0.zip"}','2026-12-23T07:40:33.865Z','2026-12-23T07:40:34.640Z','2026-12-19T19:41:06.988Z','2026-12-23T07:40:34.640Z');
-- SELECT '<h5>INSERT SQL DONE v.0.001</h5>';
SELECT '<h4>'||(SELECT COUNT(*) FROM applications)||' applications count...</h4>';
SELECT '<h4>'||(SELECT COUNT(*) FROM services)||' services count...</h4>';
SELECT '<h4>'||(SELECT COUNT(*) FROM tools)||' tools count...</h4>';
SELECT '<h4>'||(SELECT COUNT(*) FROM plugins)||' plugins count...</h4>';
--SELECT '<h1>UPDATE SQL SCRIPT DONE</h1>';
SELECT '<h1>UPDATE SCRIPT RUNNING</h1>';
PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS applications (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  key TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  description TEXT NOT NULL DEFAULT '',
  category TEXT NOT NULL DEFAULT '',
  kind TEXT NOT NULL DEFAULT 'system',
  icon TEXT NOT NULL DEFAULT '•',
  version TEXT NOT NULL DEFAULT '1.0.0',
  latest_version TEXT NOT NULL DEFAULT '',
  installed_version TEXT NOT NULL DEFAULT '',
  command TEXT NOT NULL DEFAULT '',
  command_alt TEXT NOT NULL DEFAULT '',
  args TEXT NOT NULL DEFAULT '',
  download_url TEXT NOT NULL DEFAULT '',
  manifest_url TEXT NOT NULL DEFAULT '',
  archive_file TEXT NOT NULL DEFAULT '',
  entry TEXT NOT NULL DEFAULT 'index.html',
  install_target TEXT NOT NULL DEFAULT 'data',
  installed_path TEXT NOT NULL DEFAULT '',
  sha256 TEXT NOT NULL DEFAULT '',
  auto_update INTEGER NOT NULL DEFAULT 0,
  enabled INTEGER NOT NULL DEFAULT 1,
  metadata TEXT NOT NULL DEFAULT '{}',
  last_checked TEXT NOT NULL DEFAULT '',
  last_updated TEXT NOT NULL DEFAULT '',
  created_at TEXT NOT NULL DEFAULT '',
  updated_at TEXT NOT NULL DEFAULT ''
);
INSERT OR REPLACE INTO applications VALUES(1,'sqlite','SQLite','SQLite','Anwendungen','archive','▣','1.0.0','1.0.1','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/SQLite.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/SQLite.json','archives/lc2-demo-app-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\sqlite','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2-demo-app","archive":"lc2-demo-app-1.0.0.zip"}','2026-12-23T07:40:33.865Z','2026-12-23T07:40:34.640Z','2026-12-19T19:41:06.988Z','2026-12-23T07:40:34.640Z');
INSERT OR REPLACE INTO applications VALUES(2,'org-letztechance-lc2container','LC2Overview - Apache, PHP and MySQL Container','LC2Container','Container','archive','▣','1.0.0','1.0.1','1.0.1','','','cmd java -version','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/container/lc2containerservice.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/container/lc2containerservice.zip.manifest.json','archives/org-letztechance-lc2container-1.0.0.zip','app/lc2container/index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\org-letztechance-lc2container','',0,1,'{"template":"web","generated":true,"projectDir":"generated/org-letztechance-lc2container","archive":"org-letztechance-lc2container-1.0.0.zip"}','2026-12-22T16:22:39.101Z','2026-12-22T16:22:40.040Z','2026-12-19T21:44:24.635Z','2026-12-22T16:22:40.041Z');
INSERT OR REPLACE INTO applications VALUES(3,'maven','Maven','Maven - Download Maven build tool','build, distributable','archive','▣','1.9.8.0','1.9.8.0','1.9.8.0','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/build/apache-maven.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/build/apache-maven.zip.manifest.json','archives/maven-1.9.8.0.zip','index.html','app','L:\git\Microsoft-Windows\LC2Overview\bin\runtime\apps\maven','',0,1,'{"template":"web","generated":true,"projectDir":"generated/maven","archive":"maven-1.9.8.0.zip"}','2026-12-20T22:35:41.629Z','2026-12-20T10:13:48.861Z','2026-12-20T09:49:18.079Z','2026-12-20T22:35:41.861Z');
INSERT OR REPLACE INTO applications VALUES(4,'sqlite3_and_scripts','LC2Overview - Resources - Sqlite3, Batches and Scripts für Windows','Sqlite3, Batches and Scripts für Windows','Anwendungen','archive','▣','1.0.0','1.0.1','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/sqlite3win.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/sqlite3win.zip.manifest.json','archives/lc2-demo-app-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\sqlite3_and_scripts','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2-demo-app","archive":"lc2-demo-app-1.0.0.zip"}','2026-12-22T15:36:09.128Z','2026-12-21T15:31:49.117Z','2026-12-19T19:41:06.988Z','2026-12-22T15:36:09.147Z');
INSERT OR REPLACE INTO applications VALUES(5,'lc2containerservice-backend','lc2containerservice_backend','lc2containerservice_backend - The Apache, PHP and MySQL main container (use another apache for production)','build, distributable','archive','▣','1.1.8.0','1.1.8.0','','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/container/lc2containerservice_backend.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/container/lc2containerservice_backend.zip.manifest.json','archives/lc2containerservice-backend-1.1.8.0.zip','index.html','app','','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2containerservice-backend","archive":"lc2containerservice-backend-1.1.8.0.zip"}','','','2026-12-20T09:52:36.984Z','2026-12-20T09:52:36.984Z');
INSERT OR REPLACE INTO applications VALUES(6,'lc2containerservice-frontend','lc2containerservice_frontend','lc2containerservice_frontend.zip - The Apache, PHP and MySQL main container ui (don´t use this in production)','build, distributable','archive','▣','1.1.8.0','1.1.8.0','','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/container/lc2containerservice_frontend.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/container/lc2containerservice_frontend.zip.manifest.json','archives/lc2containerservice-frontend-1.1.8.0.zip','index.html','app','','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2containerservice-frontend","archive":"lc2containerservice-frontend-1.1.8.0.zip"}','','','2026-12-20T09:53:58.407Z','2026-12-20T09:53:58.407Z');
INSERT OR REPLACE INTO applications VALUES(7,'lc2uibackend','LC2UIBackend','LC2UIBackend-0.0.1-SNAPSHOT.jar - A service using Apache, PHP and MySQL main container ui (don´t use this in production)','services, ui','archive','▣','0.1','0.1','','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/libs/LC2UIBackend-0.0.1-SNAPSHOT.jar','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/libs/LC2UIBackend-0.0.1-SNAPSHOT.jar.manifest.json','archives/lc2uibackend-0.1.zip','index.html','app','','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2uibackend","archive":"lc2uibackend-0.1.zip"}','','','2026-12-20T09:55:43.166Z','2026-12-20T09:55:43.166Z');
INSERT OR REPLACE INTO applications VALUES(8,'LC2Navigigator2027v1','sqlite3win.zipv1','sqlite3win.zip','sqlite','archive','▣','1.0.0','1.0.1','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/sqlite3win.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/sqlite3win.zip.manifest.json','archives/sqlite3win-zip-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\sqlite3win-zip','',0,1,'{"template":"web","generated":true,"projectDir":"generated/sqlite3win-zip","archive":"sqlite3win-zip-1.0.0.zip"}','2026-12-20T22:35:42.970Z','2026-12-20T12:18:39.149Z','2026-12-20T12:16:55.824Z','2026-12-20T22:35:43.227Z');
INSERT OR REPLACE INTO applications VALUES(9,'lc2ai-image','lc2ai_image','lc2ai_image','sqlite','archive','▣','1.0.0','1.0.1','','','','','https://release-assets.githubusercontent.com/github-production-release-asset/652941996/74b6ae5c-35e9-4cf8-af0d-60a74029073b?sp=r&sv=2018-11-09&sr=b&spr=https&se=2026-09-16T18%3A41%3A28Z&rscd=attachment%3B+filename%3DStabilityMatrix-win-x64.zip&rsct=application%2Foctet-stream&skoid=96c2d410-5711-43a1-aedd-ab1947aa7ab0&sktid=398a6654-997b-47e9-b12b-9515b896b4de&skt=2026-09-16T17%3A41%3A13Z&ske=2026-09-16T18%3A41%3A28Z&sks=b&skv=2018-11-09&sig=ov1ZhmiXRn%2BlJwVyewy%2F8ks0%2BhOsAge%2BmxANvozqbHY%3D&jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmVsZWFzZS1hc3NldHMuZ2l0aHVidXNlcmNvbnRlbnQuY29tIiwia2V5Ijoia2V5MSIsImV4cCI6MTc4OTU4NDg3OCwibmJmIjoxNzg5NTgxMjc4LCJwYXRoIjoicmVsZWFzZWFzc2V0cHJvZHVjdGlvbi5ibG9iLmNvcmUud2luZG93cy5uZXQifQ.b778RXz68P4m25VRh7DPxfwH9PRL92RvYWeSumrRM6U&response-content-disposition=attachment%3B%20filename%3DStabilityMatrix-win-x64.zip&response-content-type=application%2Foctet-stream','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/lc2ai_image.manifest.json','archives/lc2ai-image-1.0.0.zip','index.html','app','','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2ai-image","archive":"lc2ai-image-1.0.0.zip"}','2026-12-20T23:08:39.951Z','','2026-12-20T22:31:33.369Z','2026-12-20T23:08:39.951Z');
INSERT OR REPLACE INTO applications VALUES(10,'StabilityMatrix-win-x64','StabilityMatrix-win-x64','ai,image,video','ai,image,video','archive','▣','1.0.0','1.0.1','1.0.1','cmd java -version','cmd java -version','cmd java -version','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/tools/matrix-3d.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/lc2ai_image.manifest.json','archives/matrix-3d-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\StabilityMatrix-win-x64','',0,1,'{"template":"web","generated":true,"projectDir":"generated/matrix-3d","archive":"matrix-3d-1.0.0.zip"}','2026-12-21T15:01:39.268Z','2026-12-21T14:04:55.402Z','2026-12-20T23:17:44.902Z','2026-12-21T15:01:39.757Z');
INSERT OR REPLACE INTO applications VALUES(11,'maven222','Maven','Maven - Download Maven build tool','build, distributable','archive','▣','1.9.8.0','1.9.8.0','1.9.8.0','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/build/apache-maven.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/build/apache-maven.zip.manifest.json','archives/maven-1.9.8.0.zip','index.html','app','L:\git\Microsoft-Windows\LC2Overview\bin\runtime\apps\maven','',0,1,'{"template":"web","generated":true,"projectDir":"generated/maven","archive":"maven-1.9.8.0.zip"}','2026-12-20T22:35:41.629Z','2026-12-20T10:13:48.861Z','2026-12-20T09:49:18.079Z','2026-12-20T22:35:41.861Z');
INSERT OR REPLACE INTO applications VALUES(12,'ANT22','ANT- Download Maven build tool','build, distributable','archive','▣','1.1.8.0','1.0.1','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/build/apache-ant.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/build/apache-ant.zip.manifest.json','archives/ant-1.1.8.0.zip','index.html','app','L:\git\Microsoft-Windows\LC2Overview\bin\runtime\apps\ant','','0',1,'{"template":"web","generated":true,"projectDir":"generated/ant","archive":"ant-1.1.8.0.zip"}','2026-12-20T22:35:41.862Z','2026-12-20T10:05:34.247Z','2026-12-20T09:50:56.815Z','2026-12-20T22:35:42.093Z','');
CREATE TABLE IF NOT EXISTS tools (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  key TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  description TEXT NOT NULL DEFAULT '',
  category TEXT NOT NULL DEFAULT '',
  kind TEXT NOT NULL DEFAULT 'system',
  icon TEXT NOT NULL DEFAULT '•',
  version TEXT NOT NULL DEFAULT '1.0.0',
  latest_version TEXT NOT NULL DEFAULT '',
  installed_version TEXT NOT NULL DEFAULT '',
  command TEXT NOT NULL DEFAULT '',
  command_alt TEXT NOT NULL DEFAULT '',
  args TEXT NOT NULL DEFAULT '',
  download_url TEXT NOT NULL DEFAULT '',
  manifest_url TEXT NOT NULL DEFAULT '',
  archive_file TEXT NOT NULL DEFAULT '',
  entry TEXT NOT NULL DEFAULT 'index.html',
  install_target TEXT NOT NULL DEFAULT 'data',
  installed_path TEXT NOT NULL DEFAULT '',
  sha256 TEXT NOT NULL DEFAULT '',
  auto_update INTEGER NOT NULL DEFAULT 0,
  enabled INTEGER NOT NULL DEFAULT 1,
  metadata TEXT NOT NULL DEFAULT '{}',
  last_checked TEXT NOT NULL DEFAULT '',
  last_updated TEXT NOT NULL DEFAULT '',
  created_at TEXT NOT NULL DEFAULT '',
  updated_at TEXT NOT NULL DEFAULT ''
);
INSERT OR REPLACE INTO tools VALUES(1,'calc','Rechner (calc)','Rechner des Betriebssystems starten.','System','system','🧮','1.0.0','1.0.0','','calc.exe','calc','','','','','','data','','',0,1,'{}','2026-12-20T22:35:43.489Z','','2026-12-19T19:41:06.770Z','2026-12-20T22:35:43.489Z');
INSERT OR REPLACE INTO tools VALUES(2,'notepad','Editor (notepad)','Texteditor des Betriebssystems öffnen.','System','system','📝','1.0.0','1.0.0','','notepad.exe','notepad','','','','','','data','','',0,1,'{}','2026-12-20T22:35:43.489Z','','2026-12-19T19:41:06.867Z','2026-12-20T22:35:43.489Z');
INSERT OR REPLACE INTO tools VALUES(3,'python','Python','Python-Interpreter – gibt die Version aus und führt Skripte aus.','Programmiersprache','system','🐍','1.0.0','1.0.0','','python.exe','py','--version','','','','','data','','',0,1,'{}','2026-12-20T23:33:08.207Z','','2026-12-19T19:41:06.868Z','2026-12-20T23:33:08.207Z');
INSERT OR REPLACE INTO tools VALUES(4,'java','Java (java.exe)','Java-Laufzeit – gibt die installierte Version aus.','Laufzeitumgebung','system','☕','1.0.0','1.0.0','','java.exe','java','-version','','','','','data','','',0,1,'{}','2026-12-20T22:35:43.489Z','','2026-12-19T19:41:06.869Z','2026-12-20T22:35:43.489Z');
INSERT OR REPLACE INTO tools VALUES(5,'lc2-demo-tool','LC2 Web-Werkzeug (Demo)','Beispiel-Werkzeug mit index.html und Update-Logik; wird in den App-Ordner (runtime/apps) entpackt.','Werkzeuge','archive','⚙','1.0.0','1.0.0','1.0.0','','','','','','archives/lc2-demo-tool-1.0.0.zip','index.html','app','L:\git\Microsoft-Windows\LC2Overview\bin\runtime\apps\lc2-demo-tool','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2-demo-tool","archive":"lc2-demo-tool-1.0.0.zip"}','2026-12-20T22:35:43.489Z','2026-12-19T21:32:46.385Z','2026-12-19T19:41:07.024Z','2026-12-20T22:35:43.489Z');
INSERT OR REPLACE INTO tools VALUES(6,'test','java -version','java -version','test','archive','⚙','1.0.0','1.0.0','1.0.0','','','java -version','','','archives/test-1.0.0.zip','main.py','app','L:\git\Microsoft-Windows\LC2Overview\bin\runtime\apps\test','',0,1,'{"template":"python","generated":true,"projectDir":"generated/test","archive":"test-1.0.0.zip"}','2026-12-20T22:35:43.490Z','2026-12-19T20:17:38.682Z','2026-12-19T20:17:09.331Z','2026-12-20T22:35:43.490Z');
INSERT OR REPLACE INTO tools VALUES(7,'matrix-3d-ai','matrix-3d ai','matrix-3d ai https://github.com/SkyworkAI/Matrix-3D/archive/refs/heads/main.zip','matrix-3d ai','archive','⚙','1.0.0','1.0.1','','','','','https://github.com/SkyworkAI/Matrix-3D/archive/refs/heads/main.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/lc2ai_image.manifest.json','archives/matrix-3d-ai-1.0.0.zip','index.html','app','','',0,1,'{"template":"command","generated":true,"projectDir":"generated/matrix-3d-ai","archive":"matrix-3d-ai-1.0.0.zip"}','2026-12-20T23:41:11.884Z','','2026-12-20T23:30:46.680Z','2026-12-20T23:41:11.884Z');
CREATE TABLE IF NOT EXISTS services (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  key TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  description TEXT NOT NULL DEFAULT '',
  category TEXT NOT NULL DEFAULT '',
  kind TEXT NOT NULL DEFAULT 'system',
  icon TEXT NOT NULL DEFAULT '•',
  version TEXT NOT NULL DEFAULT '1.0.0',
  latest_version TEXT NOT NULL DEFAULT '',
  installed_version TEXT NOT NULL DEFAULT '',
  command TEXT NOT NULL DEFAULT '',
  command_alt TEXT NOT NULL DEFAULT '',
  args TEXT NOT NULL DEFAULT '',
  download_url TEXT NOT NULL DEFAULT '',
  manifest_url TEXT NOT NULL DEFAULT '',
  archive_file TEXT NOT NULL DEFAULT '',
  entry TEXT NOT NULL DEFAULT 'index.html',
  install_target TEXT NOT NULL DEFAULT 'data',
  installed_path TEXT NOT NULL DEFAULT '',
  sha256 TEXT NOT NULL DEFAULT '',
  auto_update INTEGER NOT NULL DEFAULT 0,
  enabled INTEGER NOT NULL DEFAULT 1,
  metadata TEXT NOT NULL DEFAULT '{}',
  last_checked TEXT NOT NULL DEFAULT '',
  last_updated TEXT NOT NULL DEFAULT '',
  created_at TEXT NOT NULL DEFAULT '',
  updated_at TEXT NOT NULL DEFAULT ''
);
INSERT OR REPLACE INTO services VALUES(1,'runtime-service','Runtime- & Datenbankdienst','Zeigt Runtime-Ordner, aktive Instanzen und die Statistik der lokalen SQLite-Datenbank.','Runtime','internal','◉','1.0.0','1.0.0','0.1.0.0','builtin:runtime-info','cmd java -version','','','','','','data','','',0,1,'{}','2026-12-22T13:02:26.710Z','2026-12-22T13:02:27.257Z','2026-12-19T19:41:06.869Z','2026-12-19T19:41:06.869Z');
INSERT OR REPLACE INTO services VALUES(2,'site-check','Website-Statusdienst','Prüft die Erreichbarkeit des Webservices und zählt die Themen im Index.','Netzwerk','internal','🌐','1.0.0','1.0.0','0.1.0.0','builtin:site-check','cmd java -version','','','','','','data','','',0,1,'{}','2026-12-22T13:02:26.710Z','2026-12-22T13:02:27.257Z','2026-12-19T19:41:06.869Z','2026-12-19T19:41:06.869Z');
INSERT OR REPLACE INTO services VALUES(3,'lc2-demo-service','LC2 Kern Dienst','Diverse Services','Dienste','archive','◉','1.0.0','1.0.0','0.1.0.0','','cmd java -version','','','','archives/lc2-demo-service-1.0.0.zip','main.js','app','','',0,1,'{"template":"node","generated":true,"projectDir":"generated/lc2-demo-service","archive":"lc2-demo-service-1.0.0.zip"}','2026-12-22T13:02:26.710Z','2026-12-22T13:02:27.257Z','2026-12-19T19:41:07.067Z','2026-12-20T22:35:43.491Z');
INSERT OR REPLACE INTO services VALUES(4,'lc2overview-apache-php-and-mysql-database-contai','LC2Overview - Apache PHP and MySQL Database Container','LC2Overview - Apache PHP and MySQL Database Container','Dienste','archive','◉','1.0.0','1.0.1','1.0.1','','cmd java -version','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/sqlite3_and_scripts.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/sqlite3_and_scripts.zip.json','archives/lc2overview-apache-php-and-mysql-database-contai-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\lc2overview-apache-php-and-mysql-database-contai','',0,1,'{"template":"node","generated":true,"projectDir":"generated/lc2overview-apache-php-and-mysql-database-contai","archive":"lc2overview-apache-php-and-mysql-database-contai-1.0.0.zip"}','2026-12-22T16:15:10.926Z','2026-12-22T16:15:11.398Z','2026-12-21T18:12:29.986Z','2026-12-22T16:15:11.398Z');
INSERT OR REPLACE INTO services VALUES(5,'lc2-rotating-tor-proxy','LC2 Rotating Tor Proxy','LC2 Rotating Tor Proxy  Container','Dienste','archive','◉','1.0.0','1.0.2','1.0.1','builtin:site-check','cmd java -version','cmd java -version','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/container/LC2RotatingTorproxy.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/container/LC2RotatingTorproxy.manifest.json','archives/lc2-rotating-tor-proxy-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\lc2-rotating-tor-proxy','',0,1,'{"template":"node","generated":true,"projectDir":"generated/lc2-rotating-tor-proxy","archive":"lc2-rotating-tor-proxy-1.0.0.zip"}','2026-12-22T15:38:38.255Z','2026-12-22T14:26:19.203Z','2026-12-21T18:21:12.978Z','2026-12-22T15:38:38.806Z');
INSERT OR REPLACE INTO services VALUES(6,'ai_agent','ai_agent','ai_agent','Dienste','archive','◉','1.0.0','1.0.0','0.1.0.0','builtin:site-check','cmd java -version','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/tools/LC2CRC32.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/tools/LC2CRC32.zip.manifest.json','','main.js','app','','',0,1,'{}','2026-12-22T13:02:26.710Z','2026-12-22T13:02:27.257Z','2026-12-21T18:23:16.638Z','2026-12-21T18:24:11.438Z');
INSERT OR REPLACE INTO services VALUES(7,'lc2container_backend','LC2Container Apache,PHP,MySQL Backend','LC2Container Apache,PHP,MySQL Backend','Dienste','archive','◉','1.0.1','1.0.1','1.0.1','builtin:site-check','cmd java -version','cmd java -version','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/container/lc2containerservice-backend.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/container/lc2containerservice-backend.manifest.json','','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\lc2container_backend','',1,1,'{}','2026-12-22T13:41:20.149Z','2026-12-22T13:41:20.180Z','2026-12-20T22:35:41.628Z','2026-12-22T13:02:27.257Z');
INSERT OR REPLACE INTO services VALUES(8,'lc2containerservice_frontend','LC2Container Apache,PHP,MySQL Frontend','LC2Container Apache,PHP,MySQL Frontend','Dienste','archive','◉','1.0.1','1.0.1','1.0.1','builtin:site-check','cmd java -version','cmd java -version','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/container/lc2containerservice-frontend.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/container/lc2containerservice-frontend.manifest.json','','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\lc2containerservice_frontend','',1,1,'{}','2026-12-22T13:02:26.710Z','2026-12-22T13:41:36.708Z','2026-12-20T09:53:58.407Z','2026-12-22T13:02:27.257Z');
CREATE TABLE IF NOT EXISTS plugins (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  key TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  description TEXT NOT NULL DEFAULT '',
  category TEXT NOT NULL DEFAULT '',
  kind TEXT NOT NULL DEFAULT 'system',
  icon TEXT NOT NULL DEFAULT '•',
  version TEXT NOT NULL DEFAULT '1.0.0',
  latest_version TEXT NOT NULL DEFAULT '',
  installed_version TEXT NOT NULL DEFAULT '',
  command TEXT NOT NULL DEFAULT '',
  command_alt TEXT NOT NULL DEFAULT '',
  args TEXT NOT NULL DEFAULT '',
  download_url TEXT NOT NULL DEFAULT '',
  manifest_url TEXT NOT NULL DEFAULT '',
  archive_file TEXT NOT NULL DEFAULT '',
  entry TEXT NOT NULL DEFAULT 'index.html',
  install_target TEXT NOT NULL DEFAULT 'data',
  installed_path TEXT NOT NULL DEFAULT '',
  sha256 TEXT NOT NULL DEFAULT '',
  auto_update INTEGER NOT NULL DEFAULT 0,
  enabled INTEGER NOT NULL DEFAULT 1,
  metadata TEXT NOT NULL DEFAULT '{}',
  last_checked TEXT NOT NULL DEFAULT '',
  last_updated TEXT NOT NULL DEFAULT '',
  created_at TEXT NOT NULL DEFAULT '',
  updated_at TEXT NOT NULL DEFAULT ''
);
INSERT OR REPLACE INTO plugins VALUES(1,'sql-editor','SQL-Editor','SQLite-Editor für die lokale Runtime-Datenbank (Tabellen, Abfragen, Export).','Werkzeuge','internal','🗄','1.0.0','','','builtin:sql-editor','','','','','','','data','','',0,1,'{}','','','2026-12-19T19:41:06.869Z','2026-12-19T19:41:06.869Z');
INSERT OR REPLACE INTO plugins VALUES(2,'file-explorer','Datei- & Laufwerks-Explorer','Durchsucht Laufwerke, Ordner und Dateien mit Vorschau, Pfadleiste und Schnellzugriffen.','Werkzeuge','internal','📁','1.0.0','','','builtin:explorer','','','','','','','data','','',0,1,'{}','','','2026-12-19T19:41:06.869Z','2026-12-19T19:41:06.869Z');
INSERT OR REPLACE INTO plugins VALUES(3,'lc2-demo-plugin','LC2 Demo-Plugin','Vom Generator erzeugtes Beispiel-Plugin. Nach der Installation öffnet sich die enthaltene index.html.','Plugins','archive','◆','1.0.0','1.0.0','1.0.0','','','','','','archives/lc2-demo-plugin-1.0.0.zip','index.html','data','C:\Users\david\AppData\Roaming\letztechance-themenviewer\data\lc2-demo-plugin','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2-demo-plugin","archive":"lc2-demo-plugin-1.0.0.zip"}','2026-12-20T22:35:43.491Z','2026-12-21T17:32:55.872Z','2026-12-19T19:41:07.524Z','2026-12-21T17:32:55.872Z');
CREATE TABLE runtime_instances (id TEXT PRIMARY KEY, name TEXT NOT NULL, pid INTEGER NOT NULL, started_at TEXT NOT NULL, last_seen TEXT NOT NULL, runtime_dir TEXT NOT NULL);
INSERT OR REPLACE INTO runtime_instances VALUES('default:23076:mxzrqs7n','Standard',23076,'2026-12-23T06:45:45.432Z','2026-12-23T09:16:41.705Z','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime');
CREATE TABLE IF NOT EXISTS files (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  key TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  description TEXT NOT NULL DEFAULT '',
  category TEXT NOT NULL DEFAULT '',
  kind TEXT NOT NULL DEFAULT 'system',
  icon TEXT NOT NULL DEFAULT '•',
  version TEXT NOT NULL DEFAULT '1.0.0',
  latest_version TEXT NOT NULL DEFAULT '',
  installed_version TEXT NOT NULL DEFAULT '',
  command TEXT NOT NULL DEFAULT '',
  command_alt TEXT NOT NULL DEFAULT '',
  args TEXT NOT NULL DEFAULT '',
  download_url TEXT NOT NULL DEFAULT '',
  manifest_url TEXT NOT NULL DEFAULT '',
  archive_file TEXT NOT NULL DEFAULT '',
  entry TEXT NOT NULL DEFAULT 'index.html',
  install_target TEXT NOT NULL DEFAULT 'data',
  installed_path TEXT NOT NULL DEFAULT '',
  sha256 TEXT NOT NULL DEFAULT '',
  auto_update INTEGER NOT NULL DEFAULT 0,
  enabled INTEGER NOT NULL DEFAULT 1,
  metadata TEXT NOT NULL DEFAULT '{}',
  last_checked TEXT NOT NULL DEFAULT '',
  last_updated TEXT NOT NULL DEFAULT '',
  created_at TEXT NOT NULL DEFAULT '',
  updated_at TEXT NOT NULL DEFAULT ''
);
PRAGMA writable_schema=ON;
CREATE TABLE IF NOT EXISTS sqlite_sequence(name,seq);
DELETE FROM sqlite_sequence;
INSERT OR REPLACE INTO sqlite_sequence VALUES('tools',7);
INSERT OR REPLACE INTO sqlite_sequence VALUES('services',8);
INSERT OR REPLACE INTO sqlite_sequence VALUES('plugins',3);
INSERT OR REPLACE INTO sqlite_sequence VALUES('applications',12);
PRAGMA writable_schema=OFF;
COMMIT;

SELECT '<h4>'||(SELECT COUNT(*) FROM applications)||' applications count...</h4>';
SELECT '<h4>'||(SELECT COUNT(*) FROM services)||' services count...</h4>';
SELECT '<h4>'||(SELECT COUNT(*) FROM tools)||' tools count...</h4>';
SELECT '<h4>'||(SELECT COUNT(*) FROM plugins)||' plugins count...</h4>';
--SELECT '<h1>UPDATE SQL SCRIPT DONE</h1>';
SELECT '<h1>SQL SCRIPT DONE</h1>';