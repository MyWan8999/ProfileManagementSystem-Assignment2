<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Profile Saved</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <h1>Profile Saved Successfully!</h1>
    <div class="card">
        <p><b>Name:</b> ${profile.name}</p>
        <p><b>Student ID:</b> ${profile.studentId}</p>
        <p><b>Program:</b> ${profile.program}</p>
        <p><b>Email:</b> ${profile.email}</p>
        <p><b>Hobbies:</b> ${profile.hobbies}</p>
        <p><b>Introduction:</b> ${profile.introduction}</p>
        <br>
        <a href="index.html">Back to Form</a> | 
        <a href="viewProfiles.jsp">View All Profiles</a>
    </div>
</body>
</html>