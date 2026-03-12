<!DOCTYPE html>
<html>
<head>
    <title>Orphanage System | Entry</title>
    <style>
        h1{
            color:rgb(255,255,255)
        }
        body { 
            font-family: 'Segoe UI', sans-serif; 
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0, 0, 0, 0.6)), url('https://images.unsplash.com/photo-1488521787991-ed7bbaae773c?auto=format&fit=crop&w=1350&q=80');
            background-size: cover; background-attachment: fixed;
            display: flex; flex-direction: column; justify-content: center; align-items: center; height: 100vh; margin: 0; 
        }
        .form-box { background: rgba(255, 255, 255, 0.95); padding: 40px; border-radius: 15px; width: 350px; box-shadow: 0 10px 30px rgba(0,0,0,0.5); }
        h2 { text-align: center; color: #333; margin-bottom: 20px; }
        input { width: 100%; padding: 12px; margin: 10px 0; border: 1px solid #ccc; border-radius: 8px; box-sizing: border-box; }
        .btn { width: 100%; padding: 12px; border: none; border-radius: 8px; cursor: pointer; font-weight: bold; font-size: 16px; transition: 0.3s; color: white; }
        .login-btn { background: #28a745; }
        .reg-btn { background: #007bff; }
        .toggle-text { text-align: center; margin-top: 15px; font-size: 14px; }
        .toggle-link { color: #007bff; cursor: pointer; font-weight: bold; }
        .hidden { display: none; }
    </style>
</head>
<body>
    <header><h1>Orphanage System</h1></header>
    <div class="form-box">
        <div id="loginSection">
            <h2>Login</h2>
            <form action="loginProcess.jsp" method="post">
                <input type="text" name="username" placeholder="Username" required>
                <input type="password" name="password" placeholder="Password" required>
                <button type="submit" class="btn login-btn">Login</button>
            </form>
            <div class="toggle-text">New user? <span class="toggle-link" onclick="toggle()">Register here</span></div>
        </div>

        <div id="registerSection" class="hidden">
            <h2>User Registration</h2>
            <form action="registerProcess.jsp" method="post">
                <input type="text" name="username" placeholder="Choose Username" required>
                <input type="password" name="password" placeholder="Create Password" required>
                <button type="submit" class="btn reg-btn">Sign Up</button>
            </form>
            <div class="toggle-text">Already have an account? <span class="toggle-link" onclick="toggle()">Back to Login</span></div>
        </div>
    </div>
    <script>
        function toggle() {
            document.getElementById('loginSection').classList.toggle('hidden');
            document.getElementById('registerSection').classList.toggle('hidden');
        }
    </script>
</body>
</html>