<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    isELIgnored="false"
 %>
    
    
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SPLITBILL - Split Your Bills Easily</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Arial', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .container {
            text-align: center;
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 60px 40px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            min-width: 400px;
        }

        .logo {
            font-size: 3.5rem;
            font-weight: bold;
            color: #ffffff;
            margin-bottom: 10px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
            letter-spacing: 3px;
        }

        .tagline {
            color: #f0f0f0;
            font-size: 1.1rem;
            margin-bottom: 40px;
            opacity: 0.9;
        }

        .button-container {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            padding: 15px 30px;
            font-size: 1.1rem;
            font-weight: 600;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s ease;
            min-width: 120px;
        }

        .btn-login {
            background: #ffffff;
            color: #667eea;
            box-shadow: 0 4px 15px rgba(255, 255, 255, 0.3);
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(255, 255, 255, 0.4);
            background: #f8f9fa;
        }

        .btn-signup {
            background: transparent;
            color: #ffffff;
            border: 2px solid #ffffff;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }
            
            .logo {
                font-size: 2.5rem;
                letter-spacing: 2px;
            }
            
            .button-container {
                flex-direction: column;
                align-items: center;
            }
            
            .btn {
                width: 100%;
                max-width: 200px;
            }
        }

        .features {
            margin-top: 30px;
            color: #f0f0f0;
            font-size: 0.9rem;
            opacity: 0.8;
        }

        .feature-item {
            margin: 5px 0;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1 class="logo">SPLITBILL</h1>
        <p class="tagline">Split bills easily with friends</p>
        
        <div class="button-container">
            <a href="login" class="btn btn-login">Login</a>
            <a href="signup" class="btn btn-signup">Sign Up</a>
        </div>
        
       
    </div>
</body>
</html>






