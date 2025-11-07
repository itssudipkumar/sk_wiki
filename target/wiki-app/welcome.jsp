<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Welcome to the Wiki!</title>
    <link href="https://fonts.googleapis.com/css?family=Montserrat:700,400&display=swap" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #6dd5ed 0%, #2193b0 100%);
            font-family: 'Montserrat', Arial, sans-serif;
            margin: 0;
            padding: 0;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .container {
            background: rgba(255,255,255,0.95);
            border-radius: 18px;
            box-shadow: 0 8px 32px 0 rgba(31,38,135,0.37);
            padding: 48px 40px;
            text-align: center;
            max-width: 400px;
        }
        h2 {
            color: #2193b0;
            font-size: 2.5em;
            margin-bottom: 0.5em;
            letter-spacing: 1px;
        }
        p {
            color: #333;
            font-size: 1.2em;
            margin-top: 0;
        }
        .success-icon {
            font-size: 3em;
            color: #27ae60;
            margin-bottom: 0.5em;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="success-icon">&#10004;</div>
        <h2>Welcome to the Wiki!</h2>
        <p>Login successful.</p>
    </div>
</body>
</html>