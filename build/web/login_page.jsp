<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng Nhập - CarWash Pro</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        /* BẢNG MÀU ĐEN - VÀNG ĐỒNG BỘ TỪ TRANG ĐĂNG KÝ */
        :root {
            --bg-main: #0a0b0d; 
            --bg-card: #14161a; 
            --border-color: #2a2d35; 
            --yellow-accent: #ffcc00; 
            --yellow-glow: rgba(255, 204, 0, 0.4); 
            --text-main: #e0e4e8;
            --text-muted: #8a919e;
            --danger: #ef4444;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Plus Jakarta Sans', sans-serif;
        }

        body {
            background-color: var(--bg-main);
            color: var(--text-main);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* --- NAVBAR --- */
        .navbar { 
            background: #0d0f12; 
            border-bottom: 1px solid var(--border-color);
            padding: 16px 5%; 
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 100;
        }
        
        .navbar-brand {
            color: var(--yellow-accent) !important;
            font-size: 1.5rem;
            font-weight: 900;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 10px;
            letter-spacing: 1px;
            text-shadow: 0 0 15px var(--yellow-glow);
        }

        .navbar-menu {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .navbar a.nav-home-link { 
            color: var(--text-main); 
            text-decoration: none; 
            font-size: 0.95rem;
            font-weight: 600;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 6px;
            margin-right: 15px;
        }

        .navbar a.nav-home-link:hover { 
            color: var(--yellow-accent);
            text-shadow: 0 0 8px var(--yellow-glow);
        }

        .btn-register {
            background-color: transparent;
            color: var(--yellow-accent) !important;
            font-weight: bold;
            border: 1px solid var(--yellow-accent);
            padding: 8px 20px;
            border-radius: 8px;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 0.95rem;
            transition: 0.3s;
        }

        .btn-register:hover {
            background-color: rgba(255, 204, 0, 0.1);
            box-shadow: 0 0 15px var(--yellow-glow);
        }

        /* --- CONTAINER & FORM --- */
        .main-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 50px 20px;
            animation: slideUp 0.6s ease-out forwards;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .login-box {
            width: 100%;
            max-width: 450px;
            background: var(--bg-card);
            border-radius: 24px;
            border: 1px solid var(--border-color);
            box-shadow: 0 30px 60px -12px rgba(0, 0, 0, 0.5);
            padding: 40px;
        }

        .header {
            text-align: center;
            margin-bottom: 30px;
        }

        .header h1 {
            font-size: 2rem;
            font-weight: 800;
            margin-bottom: 8px;
            color: var(--yellow-accent);
            text-shadow: 0 0 15px var(--yellow-glow);
            letter-spacing: -0.5px;
        }

        .header p {
            color: var(--text-muted);
            font-size: 1rem;
        }

        .error-msg {
            background: rgba(239, 68, 68, 0.15);
            color: #fca5a5;
            padding: 14px;
            text-align: center;
            font-size: 0.95rem;
            font-weight: 600;
            border: 1px solid rgba(239, 68, 68, 0.3);
            border-radius: 12px;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 10px;
            margin-bottom: 20px;
        }

        label {
            font-size: 0.95rem;
            font-weight: 600;
            color: #cbd5e1;
        }

        .input-wrapper {
            position: relative;
            display: flex;
            align-items: center;
        }

        .input-wrapper i {
            position: absolute;
            left: 18px;
            color: var(--text-muted);
            font-size: 1.1rem;
            transition: color 0.3s ease;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 16px 18px 16px 48px; 
            background: #0d0f12;
            border: 1px solid var(--border-color);
            border-radius: 14px;
            color: #fff;
            font-size: 1rem;
            outline: none;
            transition: all 0.3s ease;
        }

        input:focus {
            border-color: var(--yellow-accent);
            box-shadow: 0 0 12px var(--yellow-glow);
            background: #1a1c23;
        }
        
        input:focus + i {
            color: var(--yellow-accent);
        }

        input::placeholder {
            color: #5a6170;
        }

        .form-options {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            font-size: 0.9rem;
        }

        .forgot-password {
            color: var(--yellow-accent);
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .forgot-password:hover {
            color: #fff;
            text-shadow: 0 0 8px var(--yellow-glow);
        }

        button[type="submit"] {
            width: 100%;
            background: linear-gradient(135deg, var(--yellow-accent), #ffaa00);
            color: #000;
            border: none;
            padding: 16px;
            font-size: 1.1rem;
            font-weight: 800;
            border-radius: 14px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 10px 20px -5px rgba(255, 204, 0, 0.3);
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
        }

        button[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 25px -5px rgba(255, 204, 0, 0.5);
            filter: brightness(1.05);
        }

        .register-link {
            text-align: center;
            margin-top: 25px;
            color: var(--text-muted);
            font-size: 0.95rem;
        }

        .register-link a {
            color: var(--yellow-accent);
            text-decoration: none;
            font-weight: 700;
            margin-left: 5px;
            transition: color 0.3s ease;
        }

        .register-link a:hover {
            color: #fff;
            text-shadow: 0 0 8px var(--yellow-glow);
        }

        /* Responsive */
        @media (max-width: 600px) {
            .navbar { flex-direction: column; gap: 15px; padding: 15px; }
            .login-box { padding: 30px 25px; }
        }
    </style>
</head>

<body>

    <div class="navbar">
        <a href="index.jsp" class="navbar-brand">
            <i class="fa-solid fa-car"></i> CarWash Pro
        </a>
        <div class="navbar-menu">
            <a href="index.jsp" class="nav-home-link"><i class="fa-solid fa-house"></i> Trang Chủ</a>
            <a href="register_page.jsp" class="btn-register"><i class="fa-solid fa-user-plus"></i> Đăng Ký</a>
        </div>
    </div>

    <div class="main-wrapper">
        <div class="login-box">
            
            <div class="header">
                <h1>Chào mừng trở lại</h1>
                <p>Đăng nhập để quản lý dịch vụ rửa xe</p>
            </div>

            <%
                String msg = (String)request.getAttribute("ERROR");
                if (msg != null && !msg.isEmpty()) {
            %>
                <div class="error-msg">
                    <i class="fa-solid fa-circle-exclamation"></i>
                    <%= msg %>
                </div>
            <%
                }
            %>
            
            <form action="login" method="post">
                <div class="form-group">
                    <label>Tài khoản Email</label>
                    <div class="input-wrapper">
                        <i class="fa-regular fa-envelope"></i>
                        <input type="text" name="txtemail" placeholder="Nhập địa chỉ email..." required>
                    </div>
                </div>

                <div class="form-group">
                    <label>Mật khẩu</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-lock"></i>
                        <input type="password" name="txtpassword" placeholder="Nhập mật khẩu..." required>
                    </div>
                </div>

                <div class="form-options">
                    <label style="display: flex; align-items: center; gap: 8px; font-size: 0.9rem; cursor: pointer; color: var(--text-muted); font-weight: 500;">
                        <input type="checkbox" style="accent-color: var(--yellow-accent); width: 16px; height: 16px;">
                        Ghi nhớ đăng nhập
                    </label>
                    
                    <a href="changePassword.jsp" class="forgot-password">Quên mật khẩu?</a>
                    
                </div>

                <button type="submit" name="btn" value="login">
                    Đăng Nhập <i class="fa-solid fa-arrow-right-to-bracket"></i>
                </button>
            </form>

            <div class="register-link">
                Chưa có tài khoản? <a href="register_page.jsp">Đăng ký ngay</a>
            </div>

        </div>
    </div>

</body>
</html>