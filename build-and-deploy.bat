@echo off
echo ========================================
echo   Student Management - Build and Deploy
echo ========================================
echo.

set TOMCAT_HOME=C:\apache-tomcat-9.0.100
set PROJECT_DIR=%~dp0
set WEBAPP_DIR=%TOMCAT_HOME%\webapps\student-management
set SERVLET_API=%TOMCAT_HOME%\lib\servlet-api.jar
set JSP_API=%TOMCAT_HOME%\lib\jsp-api.jar
set JSTL_IMPL=%TOMCAT_HOME%\webapps\examples\WEB-INF\lib\taglibs-standard-impl-1.2.5.jar
set JSTL_SPEC=%TOMCAT_HOME%\webapps\examples\WEB-INF\lib\taglibs-standard-spec-1.2.5.jar

echo [1/4] Cleaning old deployment...
if exist "%WEBAPP_DIR%" rmdir /s /q "%WEBAPP_DIR%"

echo [2/4] Creating webapp structure...
mkdir "%WEBAPP_DIR%\WEB-INF\classes"
mkdir "%WEBAPP_DIR%\WEB-INF\lib"
mkdir "%WEBAPP_DIR%\css"

echo [3/4] Compiling Java sources...
javac -source 8 -target 8 -cp "%SERVLET_API%;%JSP_API%;%JSTL_IMPL%;%JSTL_SPEC%" -d "%WEBAPP_DIR%\WEB-INF\classes" "%PROJECT_DIR%src\main\java\com\student\model\Student.java" "%PROJECT_DIR%src\main\java\com\student\dao\StudentDAO.java" "%PROJECT_DIR%src\main\java\com\student\controller\StudentServlet.java"
if errorlevel 1 (
    echo.
    echo ERROR: Compilation failed!
    pause
    exit /b 1
)
echo    Compilation successful!

echo [4/4] Copying web resources...
copy "%PROJECT_DIR%src\main\webapp\index.jsp" "%WEBAPP_DIR%\" >nul
copy "%PROJECT_DIR%src\main\webapp\student-form.jsp" "%WEBAPP_DIR%\" >nul
copy "%PROJECT_DIR%src\main\webapp\css\style.css" "%WEBAPP_DIR%\css\" >nul
copy "%PROJECT_DIR%src\main\webapp\WEB-INF\web.xml" "%WEBAPP_DIR%\WEB-INF\" >nul
copy "%JSTL_IMPL%" "%WEBAPP_DIR%\WEB-INF\lib\" >nul
copy "%JSTL_SPEC%" "%WEBAPP_DIR%\WEB-INF\lib\" >nul

echo.
echo ========================================
echo   BUILD SUCCESSFUL!
echo ========================================
echo.
echo   Deployed to: %WEBAPP_DIR%
echo.
echo   To start Tomcat run:
echo     %TOMCAT_HOME%\bin\startup.bat
echo.
echo   Then open in browser:
echo     http://localhost:8080/student-management/students
echo.
echo ========================================
