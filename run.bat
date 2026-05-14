@echo off
set CATALINA_HOME=C:\apache-tomcat-9.0.100
set TOMCAT_LIB=%CATALINA_HOME%\lib
set WEBAPP=%CATALINA_HOME%\webapps\student-management
set SRC=%~dp0src\main
set MYSQL_JAR=C:\Users\CSE-E130-Sys31\Downloads\mysql-connector-j-9.7.0\mysql-connector-j-9.7.0.jar

echo [1/3] Compiling...
if exist "%WEBAPP%" rmdir /s /q "%WEBAPP%"
mkdir "%WEBAPP%\WEB-INF\classes" "%WEBAPP%\WEB-INF\lib" "%WEBAPP%\css" "%WEBAPP%\images"
javac -source 8 -target 8 -cp "%TOMCAT_LIB%\servlet-api.jar;%TOMCAT_LIB%\jsp-api.jar;%MYSQL_JAR%" -d "%WEBAPP%\WEB-INF\classes" "%SRC%\java\com\student\model\Student.java" "%SRC%\java\com\student\dao\DatabaseUtil.java" "%SRC%\java\com\student\dao\StudentDAO.java" "%SRC%\java\com\student\controller\StudentServlet.java"
if errorlevel 1 ( echo BUILD FAILED & pause & exit /b 1 )
echo [2/3] Deploying...
copy "%SRC%\webapp\index.jsp" "%WEBAPP%\" >nul
copy "%SRC%\webapp\student-form.jsp" "%WEBAPP%\" >nul
copy "%SRC%\webapp\css\style.css" "%WEBAPP%\css\" >nul
copy "%SRC%\webapp\WEB-INF\web.xml" "%WEBAPP%\WEB-INF\" >nul
copy "%SRC%\webapp\images\vnrvjiet-logo.png" "%WEBAPP%\images\" >nul
copy "%CATALINA_HOME%\webapps\examples\WEB-INF\lib\taglibs-standard-impl-1.2.5.jar" "%WEBAPP%\WEB-INF\lib\" >nul
copy "%CATALINA_HOME%\webapps\examples\WEB-INF\lib\taglibs-standard-spec-1.2.5.jar" "%WEBAPP%\WEB-INF\lib\" >nul
copy "%MYSQL_JAR%" "%WEBAPP%\WEB-INF\lib\" >nul

echo [3/3] Starting Tomcat...
call "%CATALINA_HOME%\bin\shutdown.bat" >nul 2>&1
timeout /t 2 >nul
call "%CATALINA_HOME%\bin\startup.bat" >nul 2>&1

echo.
echo ================================
echo   READY! Open this URL:
echo   http://localhost:8081/student-management/students
echo ================================
