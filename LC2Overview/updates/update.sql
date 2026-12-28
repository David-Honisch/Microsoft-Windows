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
, sort_order INTEGER NOT NULL DEFAULT 0);
INSERT OR REPLACE INTO applications VALUES(1,'updates','LC2Overview Updater','Updates','Anwendungen','archive','▣','1.0.0','1.0.3','1.0.2','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/updates.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/updates.manifest.json','archives/lc2-demo-app-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\sqlite','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2-demo-app","archive":"lc2-demo-app-1.0.0.zip"}','2026-12-26T20:14:58.670Z','2026-12-26T13:47:49.171Z','2026-12-19T19:41:06.988Z','2026-12-26T20:14:58.752Z',0);
INSERT OR REPLACE INTO applications VALUES(2,'sqlite','SQLite3','SQLite3','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.2','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/SQLite.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/SQLite.json','archives/lc2-demo-app-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\sqlite','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2-demo-app","archive":"lc2-demo-app-1.0.0.zip"}','2026-12-26T15:32:02.340Z','2026-12-26T13:47:49.171Z','2026-12-19T19:41:06.988Z','2026-12-26T15:32:02.653Z',0);
INSERT OR REPLACE INTO applications VALUES(3,'lc2crc32','LC2CRC32','LC2CRC32','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/LC2CRC32.ZIP','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/LC2CRC32.manifest.json','archives/lc2-demo-app-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\lc2crc32','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2-demo-app","archive":"lc2-demo-app-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);
INSERT OR REPLACE INTO applications VALUES(4,'lc2stream-sha256-cli','lc2stream-sha256-cli','lc2stream-sha256-cli','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/lc2stream-sha256-cli.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/lc2stream-sha256-cli.manifest.json','archives/lc2stream-sha256-cli-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\lc2stream-sha256-cli','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2stream-sha256-cli","archive":"lc2stream-sha256-cli-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);

INSERT OR REPLACE INTO applications VALUES(5,'maven','maven','maven','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/maven.ZIP','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/maven.manifest.json','archives/maven-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\maven','',0,1,'{"template":"web","generated":true,"projectDir":"generated/maven","archive":"maven-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);
INSERT OR REPLACE INTO applications VALUES(6,'ant','ant','ant','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/ant.ZIP','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/ant.manifest.json','archives/ant-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\ant','',0,1,'{"template":"web","generated":true,"projectDir":"generated/ant","archive":"ant-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);
INSERT OR REPLACE INTO applications VALUES(7,'gradle','gradle','gradle','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/gradle.ZIP','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/gradle.manifest.json','archives/gradle-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\gradle','',0,1,'{"template":"web","generated":true,"projectDir":"generated/gradle","archive":"gradle-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);

INSERT OR REPLACE INTO applications VALUES(8,'nodejs','nodejs','nodejs','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/nodejs.ZIP','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/nodejs.manifest.json','archives/nodejs-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\nodejs','',0,1,'{"template":"web","generated":true,"projectDir":"generated/nodejs","archive":"nodejs-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);
INSERT OR REPLACE INTO applications VALUES(9,'rustc','rustc','rustc','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/rustc.ZIP','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/rustc.manifest.json','archives/rustc-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\rustc','',0,1,'{"template":"web","generated":true,"projectDir":"generated/rustc","archive":"rustc-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);

INSERT OR REPLACE INTO applications VALUES(10,'dotnet.zip','dotnet','dotnet','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/dotnet.ZIP','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/dotnet.manifest.json','archives/dotnet-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\dotnet','',0,1,'{"template":"web","generated":true,"projectDir":"generated/dotnet","archive":"dotnet-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);
INSERT OR REPLACE INTO applications VALUES(11,'msbuild.zip','msbuild','msbuild','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/msbuild.ZIP','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/msbuild.manifest.json','archives/msbuild-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\msbuild','',0,1,'{"template":"web","generated":true,"projectDir":"generated/msbuild","archive":"msbuild-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);

INSERT OR REPLACE INTO applications VALUES(12,'ollama','ollama','ollama','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/ollama.ZIP','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/ollama.manifest.json','archives/ollama-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\ollama','',0,1,'{"template":"web","generated":true,"projectDir":"generated/ollama","archive":"ollama-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);
INSERT OR REPLACE INTO applications VALUES(13,'3dmatrix','3dmatrix','3dmatrix','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/3dmatrix.ZIP','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/3dmatrix.manifest.json','archives/3dmatrix-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\3dmatrix','',0,1,'{"template":"web","generated":true,"projectDir":"generated/3dmatrix","archive":"3dmatrix-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);

-- INSERT OR REPLACE INTO applications VALUES(4,'sqlite3_and_scripts','LC2Overview - Resources - Sqlite3, Batches and Scripts für Windows','Sqlite3, Batches and Scripts für Windows','Anwendungen','archive','▣','1.0.0','1.0.1','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/sqlite3win.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/updates/LC2CRC32.manifest.json','archives/lc2-demo-app-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\sqlite3_and_scripts','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2-demo-app","archive":"lc2-demo-app-1.0.0.zip"}','2026-12-22T15:36:09.128Z','2026-12-21T15:31:49.117Z','2026-12-19T19:41:06.988Z','2026-12-22T15:36:09.147Z',0);
-- INSERT OR REPLACE INTO applications VALUES(5,'lc2containerservice-backend','lc2containerservice_backend','lc2containerservice_backend - The Apache, PHP and MySQL main container (use another apache for production)','build, distributable','archive','▣','1.1.8.0','1.1.8.0','','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/container/lc2containerservice_backend.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/container/lc2containerservice_backend.zip.manifest.json','archives/lc2containerservice-backend-1.1.8.0.zip','index.html','app','','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2containerservice-backend","archive":"lc2containerservice-backend-1.1.8.0.zip"}','','','2026-12-20T09:52:36.984Z','2026-12-20T09:52:36.984Z',0);
-- INSERT OR REPLACE INTO applications VALUES(6,'lc2containerservice-frontend','lc2containerservice_frontend','lc2containerservice_frontend.zip - The Apache, PHP and MySQL main container ui (don´t use this in production)','build, distributable','archive','▣','1.1.8.0','1.1.8.0','','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/container/lc2containerservice_frontend.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/container/lc2containerservice_frontend.zip.manifest.json','archives/lc2containerservice-frontend-1.1.8.0.zip','index.html','app','','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2containerservice-frontend","archive":"lc2containerservice-frontend-1.1.8.0.zip"}','','','2026-12-20T09:53:58.407Z','2026-12-20T09:53:58.407Z',0);
-- INSERT OR REPLACE INTO applications VALUES(7,'lc2uibackend','LC2UIBackend','LC2UIBackend-0.0.1-SNAPSHOT.jar - A service using Apache, PHP and MySQL main container ui (don´t use this in production)','services, ui','archive','▣','0.1','0.1','','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/libs/LC2UIBackend-0.0.1-SNAPSHOT.jar','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/libs/LC2UIBackend-0.0.1-SNAPSHOT.jar.manifest.json','archives/lc2uibackend-0.1.zip','index.html','app','','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2uibackend","archive":"lc2uibackend-0.1.zip"}','','','2026-12-20T09:55:43.166Z','2026-12-20T09:55:43.166Z',0);
-- INSERT OR REPLACE INTO applications VALUES(8,'LC2Navigigator2027v1','sqlite3win.zipv1','sqlite3win.zip','sqlite','archive','▣','1.0.0','1.0.1','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/sqlite3win.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/sqlite3win.zip.manifest.json','archives/sqlite3win-zip-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\sqlite3win-zip','',0,1,'{"template":"web","generated":true,"projectDir":"generated/sqlite3win-zip","archive":"sqlite3win-zip-1.0.0.zip"}','2026-12-24T23:07:25.321Z','2026-12-20T12:18:39.149Z','2026-12-20T12:16:55.824Z','2026-12-24T23:07:25.810Z',0);
-- INSERT OR REPLACE INTO applications VALUES(9,'lc2ai-image','lc2ai_image','lc2ai_image','sqlite','archive','▣','1.0.0','1.0.1','','','','','https://release-assets.githubusercontent.com/github-production-release-asset/652941996/74b6ae5c-35e9-4cf8-af0d-60a74029073b?sp=r&sv=2018-11-09&sr=b&spr=https&se=2026-09-16T18%3A41%3A28Z&rscd=attachment%3B+filename%3DStabilityMatrix-win-x64.zip&rsct=application%2Foctet-stream&skoid=96c2d410-5711-43a1-aedd-ab1947aa7ab0&sktid=398a6654-997b-47e9-b12b-9515b896b4de&skt=2026-09-16T17%3A41%3A13Z&ske=2026-09-16T18%3A41%3A28Z&sks=b&skv=2018-11-09&sig=ov1ZhmiXRn%2BlJwVyewy%2F8ks0%2BhOsAge%2BmxANvozqbHY%3D&jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmVsZWFzZS1hc3NldHMuZ2l0aHVidXNlcmNvbnRlbnQuY29tIiwia2V5Ijoia2V5MSIsImV4cCI6MTc4OTU4NDg3OCwibmJmIjoxNzg5NTgxMjc4LCJwYXRoIjoicmVsZWFzZWFzc2V0cHJvZHVjdGlvbi5ibG9iLmNvcmUud2luZG93cy5uZXQifQ.b778RXz68P4m25VRh7DPxfwH9PRL92RvYWeSumrRM6U&response-content-disposition=attachment%3B%20filename%3DStabilityMatrix-win-x64.zip&response-content-type=application%2Foctet-stream','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/lc2ai_image.manifest.json','archives/lc2ai-image-1.0.0.zip','index.html','app','','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2ai-image","archive":"lc2ai-image-1.0.0.zip"}','2026-12-20T23:08:39.951Z','','2026-12-20T22:31:33.369Z','2026-12-20T23:08:39.951Z',0);
-- INSERT OR REPLACE INTO applications VALUES(10,'StabilityMatrix-win-x64','StabilityMatrix-win-x64','ai,image,video','ai,image,video','archive','▣','1.0.0','1.0.1','1.0.1','cmd java -version','cmd java -version','cmd java -version','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/tools/matrix-3d.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/plugins/lc2ai_image.manifest.json','archives/matrix-3d-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\StabilityMatrix-win-x64','',0,1,'{"template":"web","generated":true,"projectDir":"generated/matrix-3d","archive":"matrix-3d-1.0.0.zip"}','2026-12-21T15:01:39.268Z','2026-12-21T14:04:55.402Z','2026-12-20T23:17:44.902Z','2026-12-21T15:01:39.757Z',0);
-- INSERT OR REPLACE INTO applications VALUES(11,'maven222','Maven','Maven - Download Maven build tool','build, distributable','archive','▣','1.9.8.0','1.9.8.0','1.9.8.0','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/build/apache-maven.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/build/apache-maven.zip.manifest.json','archives/maven-1.9.8.0.zip','index.html','app','L:\git\Microsoft-Windows\LC2Overview\bin\runtime\apps\maven','',0,1,'{"template":"web","generated":true,"projectDir":"generated/maven","archive":"maven-1.9.8.0.zip"}','2026-12-25T21:58:13.132Z','2026-12-20T10:13:48.861Z','2026-12-20T09:49:18.079Z','2026-12-25T21:58:13.611Z',0);
-- INSERT OR REPLACE INTO applications VALUES(12,'ANT22','ANT- Download Maven build tool','build, distributable','archive','▣','1.1.8.0','1.0.1','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/build/apache-ant.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/build/apache-ant.zip.manifest.json','archives/ant-1.1.8.0.zip','index.html','app','L:\git\Microsoft-Windows\LC2Overview\bin\runtime\apps\ant','','0',1,'{"template":"web","generated":true,"projectDir":"generated/ant","archive":"ant-1.1.8.0.zip"}','2026-12-20T22:35:41.862Z','2026-12-20T10:05:34.247Z','2026-12-20T09:50:56.815Z','2026-12-20T22:35:42.093Z','',0);
-- INSERT OR REPLACE INTO applications VALUES(1000,'sqlite3','SQLite3','SQLite3','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/SQLite.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/SQLite.json','archives/lc2-demo-app-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\sqlite','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2-demo-app","archive":"lc2-demo-app-1.0.0.zip"}','2026-12-25T21:58:13.613Z','2026-12-23T07:40:34.640Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:13.644Z',0);
-- INSERT OR REPLACE INTO applications VALUES(1001,'test','test','test','test','archive','▣','1.0.0','1.0.2','1.0.2','','','test','test.zip','test.json','archives/test-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\test','',0,1,'{"template":"web","generated":true,"projectDir":"generated/test","archive":"test-1.0.0.zip"}','2026-12-25T23:45:05.782Z','2026-12-25T23:45:05.793Z','2026-12-25T23:24:34.655Z','2026-12-25T23:45:05.793Z',0);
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
, sort_order INTEGER NOT NULL DEFAULT 0);
INSERT OR REPLACE INTO tools VALUES(1,'calc','Rechner (calc)','Rechner des Betriebssystems starten.','System','system','🧮','1.0.0','1.0.0','','calc.exe','calc','','','','','','data','','',0,1,'{}','2026-12-25T21:58:13.645Z','','2026-12-25T21:07:35.056Z','2026-12-25T21:58:13.645Z',0);
INSERT OR REPLACE INTO tools VALUES(2,'notepad','Editor (notepad)','Texteditor des Betriebssystems öffnen.','System','system','📝','1.0.0','1.0.0','','notepad.exe','notepad','','','','','','data','','',0,1,'{}','2026-12-25T21:58:13.645Z','','2026-12-25T21:07:35.057Z','2026-12-25T21:58:13.645Z',0);
INSERT OR REPLACE INTO tools VALUES(3,'node','Node.js','Node.js – gibt die installierte Version aus und führt Skripte aus.','Laufzeitumgebung','system','⬢','1.0.0','1.0.0','','node.exe','node','--version','','','','','data','','',0,1,'{}','2026-12-25T21:58:13.646Z','','2026-12-25T21:07:35.057Z','2026-12-25T21:58:13.646Z',0);
INSERT OR REPLACE INTO tools VALUES(4,'java','Java (java.exe)','Java-Laufzeit – gibt die installierte Version aus.','Laufzeitumgebung','system','☕','1.0.0','1.0.0','','java.exe','java','-version','','','','','data','','',0,1,'{}','2026-12-25T21:58:13.646Z','','2026-12-25T21:07:35.057Z','2026-12-25T21:58:13.646Z',0);
INSERT OR REPLACE INTO tools VALUES(5,'python','Python','Python-Interpreter – gibt die Version aus und führt Skripte aus.','Programmiersprache','system','🐍','1.0.0','1.0.0','','python.exe','py','--version','','','','','data','','',0,1,'{}','2026-12-25T21:58:13.646Z','','2026-12-25T21:07:35.057Z','2026-12-25T21:58:13.646Z',0);
INSERT OR REPLACE INTO tools VALUES(6,'rust','Rust','Rust-Compiler – gibt die Version aus und führt Skripte aus.','Programmiersprache','system','🦀','1.0.0','1.0.0','','rustc.exe','rustc','--version','','','','','data','','',0,1,'{}','2026-12-25T21:58:13.646Z','','2026-12-25T21:07:35.057Z','2026-12-25T21:58:13.646Z',0);

INSERT OR REPLACE INTO tools VALUES(7,'gradle','gradle','gradle','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/gradle.ZIP','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/gradle.manifest.json','archives/gradle-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\gradle','',0,1,'{"template":"web","generated":true,"projectDir":"generated/gradle","archive":"gradle-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);
INSERT OR REPLACE INTO tools VALUES(8,'maven','maven','maven','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/maven.ZIP','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/maven.manifest.json','archives/maven-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\maven','',0,1,'{"template":"web","generated":true,"projectDir":"generated/maven","archive":"maven-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);
INSERT OR REPLACE INTO tools VALUES(9,'ant','ant','ant','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/ant.ZIP','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/ant.manifest.json','archives/ant-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\ant','',0,1,'{"template":"web","generated":true,"projectDir":"generated/ant","archive":"ant-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);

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
, sort_order INTEGER NOT NULL DEFAULT 0);

INSERT OR REPLACE INTO services VALUES(1,'runtime-service','Runtime- & Datenbankdienst','Zeigt Runtime-Ordner, aktive Instanzen und die Statistik der lokalen SQLite-Datenbank.','Runtime','internal','◉','1.0.0','','','builtin:runtime-info','','','','','','','data','','',0,1,'{}','','','2026-12-25T21:07:35.057Z','2026-12-25T21:07:35.057Z',0);
INSERT OR REPLACE INTO services VALUES(2,'site-check','Website-Statusdienst','Prüft die Erreichbarkeit des Webservices und zählt die Themen im Index.','Netzwerk','internal','🌐','1.0.0','','','builtin:site-check','','','','','','','data','','',0,1,'{}','','','2026-12-25T21:07:35.057Z','2026-12-25T21:07:35.057Z',0);

INSERT OR REPLACE INTO services VALUES(3,'lc2container','lc2container','lc2container','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/lc2container.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/lc2container.manifest.json','archives/lc2container-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\lc2container','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2container","archive":"lc2container-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);

-- INSERT OR REPLACE INTO services VALUES(3,'lc2container','lc2container Apache, PHP, MySQL Container','Webservices im Index.','Netzwerk','internal','🌐','1.0.0','','','docker compose up','','','','','','','data','','',0,1,'{}','','','2026-12-25T21:07:35.057Z','2026-12-25T21:07:35.057Z',0);
INSERT OR REPLACE INTO services VALUES(4,'lc2containerservice-backend','lc2container Backend Service','lc2containerservice_backend - The Apache, PHP and MySQL main container (use another apache for production)','build, distributable','archive','▣','1.1.8.0','1.1.8.0','','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/container/lc2containerservice_backend.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/container/lc2containerservice_backend.zip.manifest.json','archives/lc2containerservice-backend-1.1.8.0.zip','index.html','app','','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2containerservice-backend","archive":"lc2containerservice-backend-1.1.8.0.zip"}','','','2026-12-20T09:52:36.984Z','2026-12-20T09:52:36.984Z',0);
INSERT OR REPLACE INTO services VALUES(5,'lc2containerservice-frontend','lc2container Frontend Service','lc2containerservice_frontend.zip - The Apache, PHP and MySQL main container ui (don´t use this in production)','build, distributable','archive','▣','1.1.8.0','1.1.8.0','','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/container/lc2containerservice_frontend.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Navigator2027/plugins/container/lc2containerservice_frontend.zip.manifest.json','archives/lc2containerservice-frontend-1.1.8.0.zip','index.html','app','','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2containerservice-frontend","archive":"lc2containerservice-frontend-1.1.8.0.zip"}','','','2026-12-20T09:53:58.407Z','2026-12-20T09:53:58.407Z',0);

INSERT OR REPLACE INTO services VALUES(6,'lc2-rotating-tor-proxy','lc2-rotating-tor-proxy','lc2-rotating-tor-proxy','Anwendungen','archive','▣','1.0.0','1.0.2','1.0.1','','','','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/LC2RotatingTorproxy.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/LC2RotatingTorproxy.manifest.json','archives/LC2RotatingTorproxy-1.0.0.zip','index.html','app','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\LC2RotatingTorproxy','',0,1,'{"template":"web","generated":true,"projectDir":"generated/lc2-rotating-tor-proxy","archive":"lc2-rotating-tor-proxy-1.0.0.zip"}','2026-12-25T21:58:10.738Z','2026-12-24T23:15:16.921Z','2026-12-19T19:41:06.988Z','2026-12-25T21:58:11.127Z',0);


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
, sort_order INTEGER NOT NULL DEFAULT 0);
INSERT OR REPLACE INTO plugins VALUES(1,'sql-editor','SQL-Editor','SQLite-Editor für die lokale Runtime-Datenbank (Tabellen, Abfragen, Export).','Werkzeuge','internal','🗄','1.0.0','','','builtin:sql-editor','','','','','','','data','','',0,1,'{}','','','2026-12-25T21:07:35.057Z','2026-12-25T21:07:35.057Z',0);
INSERT OR REPLACE INTO plugins VALUES(2,'file-explorer','Datei- & Laufwerks-Explorer','Durchsucht Laufwerke, Ordner und Dateien mit Vorschau, Pfadleiste und Schnellzugriffen.','Werkzeuge','internal','📁','1.0.0','','','builtin:explorer','','','','','','','data','','',0,1,'{}','','','2026-12-25T21:07:35.058Z','2026-12-25T21:07:35.058Z',0);
CREATE TABLE IF NOT EXISTS runtime_instances (id TEXT PRIMARY KEY, name TEXT NOT NULL, pid INTEGER NOT NULL, started_at TEXT NOT NULL, last_seen TEXT NOT NULL, runtime_dir TEXT NOT NULL);
INSERT OR REPLACE INTO runtime_instances VALUES('default:32692:my4gayea','Standard',32692,'2026-12-26T13:24:19.262Z','2026-12-26T20:14:59.146Z','D:\tools\LETZTECHANCE.ORG\lc2overview\runtime');
CREATE TABLE IF NOT EXISTS settings (key TEXT PRIMARY KEY, value TEXT NOT NULL DEFAULT 'null', description TEXT NOT NULL DEFAULT '', updated_at TEXT NOT NULL DEFAULT '');
INSERT OR REPLACE INTO settings VALUES('app.recentTopicsLimit','10','Verlauf: Themen (Anzahl)','2026-12-25T23:20:35.706Z');
INSERT OR REPLACE INTO settings VALUES('app.recentArticlesLimit','10','Verlauf: Artikel (Anzahl)','2026-12-25T23:20:39.836Z');
INSERT OR REPLACE INTO settings VALUES('app.newsItemCount','10','Neuigkeiten auf der Startseite','2026-12-25T23:20:44.450Z');
INSERT OR REPLACE INTO settings VALUES('runtime.keepDownloads','true','Heruntergeladene Dateien behalten','2026-12-26T12:49:56.229Z');
INSERT OR REPLACE INTO settings VALUES('runtime.sqlMaxRows','10000','SQL-Editor: maximale Zeilen (Neustart)','2026-12-26T12:50:29.362Z');
CREATE TABLE IF NOT EXISTS catalog_downloads (id INTEGER PRIMARY KEY AUTOINCREMENT, kind TEXT NOT NULL, item_key TEXT NOT NULL, key TEXT NOT NULL, name TEXT NOT NULL DEFAULT '', description TEXT NOT NULL DEFAULT '', url TEXT NOT NULL DEFAULT '', manifest_url TEXT NOT NULL DEFAULT '', archive_file TEXT NOT NULL DEFAULT '', version TEXT NOT NULL DEFAULT '', latest_version TEXT NOT NULL DEFAULT '', installed_version TEXT NOT NULL DEFAULT '', entry TEXT NOT NULL DEFAULT 'index.html', install_target TEXT NOT NULL DEFAULT '', sha256 TEXT NOT NULL DEFAULT '', mandatory INTEGER NOT NULL DEFAULT 0, on_startup INTEGER NOT NULL DEFAULT 0, enabled INTEGER NOT NULL DEFAULT 1, sort_order INTEGER NOT NULL DEFAULT 0, installed_path TEXT NOT NULL DEFAULT '', last_checked TEXT NOT NULL DEFAULT '', last_updated TEXT NOT NULL DEFAULT '', created_at TEXT NOT NULL DEFAULT '', updated_at TEXT NOT NULL DEFAULT '', metadata TEXT NOT NULL DEFAULT '{}', UNIQUE(kind, item_key, key));
INSERT OR REPLACE INTO catalog_downloads VALUES(3,'applications','sqlite','sqlitedll','SQLite3 v.3.5 DLL','https://sqlite.org/2026/sqlite-dll-win-x64-3550000.zip','https://sqlite.org/2026/sqlite-dll-win-x64-3550000.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/SQLite.json','','','1.0.2','1.0.2','index.html','','',0,1,1,0,'D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\sqlite\downloads\sqlitedll','2026-12-26T15:57:26.849Z','2026-12-26T13:47:48.364Z','2026-12-26T12:44:24.866Z','2026-12-26T15:57:26.849Z','{}');
INSERT OR REPLACE INTO catalog_downloads VALUES(7,'applications','sqlite','sqlite_app','SQLite3 - sqlite-tools-win-x64-3550000','sqlite-tools-win-x64-3550000','https://sqlite.org/2026/sqlite-tools-win-x64-3550000.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/SQLite.json','','','1.0.2','1.0.2','index.html','','',0,0,1,0,'D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\sqlite\downloads\sqlite_app','2026-12-26T15:57:26.873Z','2026-12-26T13:47:48.891Z','2026-12-26T13:07:18.954Z','2026-12-26T15:57:26.873Z','{}');
INSERT OR REPLACE INTO catalog_downloads VALUES(8,'applications','sqlite','sqlite_webassembly','sqlite_webassembly','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/SQLite.json','https://sqlite.org/2026/sqlite-wasm-3550000.zip','https://github.com/David-Honisch/Microsoft-Windows/raw/refs/heads/master/LC2Overview/updates/SQLite.json','','','1.0.2','1.0.2','index.html','','',0,0,1,0,'D:\tools\LETZTECHANCE.ORG\lc2overview\runtime\apps\sqlite\downloads\sqlite_webassembly','2026-12-26T15:57:26.897Z','2026-12-26T13:47:49.171Z','2026-12-26T13:09:15.923Z','2026-12-26T15:57:26.897Z','{}');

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
-- CREATE TABLE IF NOT EXISTS sqlite_sequence(name,seq);
-- DELETE FROM sqlite_sequence;
-- INSERT OR REPLACE INTO sqlite_sequence VALUES('tools',7);
-- INSERT OR REPLACE INTO sqlite_sequence VALUES('services',8);
-- INSERT OR REPLACE INTO sqlite_sequence VALUES('plugins',3);
-- INSERT OR REPLACE INTO sqlite_sequence VALUES('applications',12);
-- CREATE INDEX IF NOT EXISTS idx_catalog_downloads_item ON catalog_downloads(kind, item_key);
-- CREATE INDEX IF NOT EXISTS idx_catalog_downloads_startup ON catalog_downloads(on_startup, enabled);
-- PRAGMA writable_schema=OFF;
COMMIT;


SELECT '<h4>'||(SELECT COUNT(*) FROM applications)||' applications count...</h4>';
SELECT '<h4>'||(SELECT COUNT(*) FROM services)||' services count...</h4>';
SELECT '<h4>'||(SELECT COUNT(*) FROM tools)||' tools count...</h4>';
SELECT '<h4>'||(SELECT COUNT(*) FROM plugins)||' plugins count...</h4>';
--SELECT '<h1>UPDATE SQL SCRIPT DONE</h1>';
SELECT '<h1>SQL SCRIPT DONE</h1>';