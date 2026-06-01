<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng Ký - CarWash Pro</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght=400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        /* BẢNG MÀU ĐEN - VÀNG (ĐỒNG BỘ 100% VỚI TRANG CHỦ) */
        :root {
            --bg-main: #0a0b0d; /* Đen tuyền */
            --bg-card: #14161a; /* Đen nhám cho khối card */
            --border-color: #2a2d35; /* Xám tối cho viền */
            --yellow-accent: #ffcc00; /* Vàng rực */
            --yellow-glow: rgba(255, 204, 0, 0.4); /* Ánh sáng vàng */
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

        /* --- NAVBAR STYLES (ĐỒNG BỘ TRANG CHỦ) --- */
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

        .btn-search {
            background-color: var(--yellow-accent);
            color: #000 !important;
            font-weight: bold;
            border: none;
            padding: 10px 24px;
            border-radius: 8px;
            box-shadow: 0 0 15px var(--yellow-glow);
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 0.95rem;
            transition: 0.3s;
        }
        .btn-search:hover {
            background-color: #ffda33;
            box-shadow: 0 0 25px var(--yellow-glow);
            transform: scale(1.02);
        }

        /* --- WRAPPER & CONTAINER --- */
        .main-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 50px 20px;
            animation: slideUp 0.6s ease-out forwards;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .error-msg {
            width: 100%;
            max-width: 900px;
            background: rgba(239, 68, 68, 0.15);
            color: #fca5a5;
            padding: 16px 20px;
            text-align: center;
            font-weight: 600;
            border: 1px solid rgba(239, 68, 68, 0.3);
            border-radius: 12px;
            margin-bottom: 25px;
            backdrop-filter: blur(10px);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .container {
            width: 100%;
            max-width: 900px;
            background: var(--bg-card);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border-radius: 24px;
            border: 1px solid var(--border-color);
            box-shadow: 0 30px 60px -12px rgba(0, 0, 0, 0.5);
            overflow: hidden;
        }

        .header {
            padding: 45px 30px 25px;
            text-align: center;
            border-bottom: 1px solid var(--border-color);
            background: linear-gradient(180deg, rgba(255, 204, 0, 0.03) 0%, transparent 100%);
        }

        .header h1 {
            font-size: 2.2rem;
            font-weight: 800;
            margin-bottom: 10px;
            color: var(--yellow-accent);
            text-shadow: 0 0 15px var(--yellow-glow);
            letter-spacing: -0.5px;
        }

        .header p {
            color: var(--text-muted);
            font-size: 1.1rem;
        }

        /* --- FORM SECTION --- */
        .form-section {
            padding: 40px;
            border-bottom: 1px solid var(--border-color);
        }
        
        .form-section:last-of-type {
            border-bottom: none;
        }

        .form-section h2 {
            font-size: 1.1rem;
            margin-bottom: 30px;
            color: var(--yellow-accent);
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 25px;
            margin-bottom: 25px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 10px;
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

        /* --- CONTROL INPUTS --- */
        input[type="text"],
        input[type="email"],
        input[type="password"],
        select {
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

        select {
            padding-left: 18px;
            appearance: none;
            background-image: url("data:image/svg+xml;charset=US-ASCII,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20width%3D%22292.4%22%20height%3D%22292.4%22%3E%3Cpath%20fill%3D%22%23ffcc00%22%20d%3D%22M287%2069.4a17.6%2017.6%200%200%200-13-5.4H18.4c-5%200-9.3%201.8-12.9%205.4A17.6%2017.6%200%200%200%200%2082.2c0%205%201.8%209.3%205.4%2012.9l128%20127.9c3.6%203.6%207.8%205.4%2012.8%205.4s9.2-1.8%2012.8-5.4L287%2095c3.5-3.5%205.4-7.8%205.4-12.8%200-5-1.9-9.2-5.5-12.8z%22%2F%3E%3C%2Fsvg%3E");
            background-repeat: no-repeat;
            background-position: right 18px top 50%;
            background-size: 12px auto;
        }

        input:focus, select:focus {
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

        /* --- FILE UPLOAD --- */
        input[type="file"] {
            width: 100%;
            padding: 12px;
            background: rgba(13, 15, 18, 0.4);
            border: 2px dashed rgba(255, 204, 0, 0.2);
            border-radius: 14px;
            color: var(--text-muted);
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        input[type="file"]:hover {
            border-color: var(--yellow-accent);
            background: rgba(255, 204, 0, 0.03);
        }

        input[type="file"]::file-selector-button {
            background: rgba(255, 204, 0, 0.1);
            color: var(--yellow-accent);
            padding: 10px 20px;
            border: 1px solid rgba(255, 204, 0, 0.2);
            border-radius: 10px;
            margin-right: 20px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        input[type="file"]::file-selector-button:hover {
            background: var(--yellow-accent);
            color: #000;
        }

        select option {
            background: var(--bg-main);
            color: var(--text-main);
            padding: 10px;
        }

        /* --- CUSTOM CHECKBOX --- */
        .custom-checkbox-wrapper {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 18px;
            cursor: pointer;
            font-size: 0.95rem;
            color: #e2e8f0;
            transition: color 0.3s;
        }
        
        .custom-checkbox-wrapper:hover {
            color: white;
        }

        .custom-checkbox-wrapper input[type="checkbox"] {
            display: none;
        }

        .checkmark {
            width: 24px;
            height: 24px;
            background: #0d0f12;
            border: 2px solid var(--border-color);
            border-radius: 6px;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .custom-checkbox-wrapper input[type="checkbox"]:checked + .checkmark {
            background: var(--yellow-accent);
            border-color: var(--yellow-accent);
            box-shadow: 0 0 12px var(--yellow-glow);
        }

        .checkmark::after {
            content: '\f00c';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
            color: #000;
            font-size: 12px;
            opacity: 0;
            transform: scale(0);
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .custom-checkbox-wrapper input[type="checkbox"]:checked + .checkmark::after {
            opacity: 1;
            transform: scale(1);
        }

        /* --- SUBMIT AREA --- */
        .submit-area {
            padding: 40px;
            text-align: center;
            background: rgba(13, 15, 18, 0.4);
            border-top: 1px solid var(--border-color);
        }

        button[type="submit"] {
            background: linear-gradient(135deg, var(--yellow-accent), #ffaa00);
            color: #000;
            border: none;
            padding: 18px 50px;
            font-size: 1.15rem;
            font-weight: 800;
            border-radius: 14px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 10px 20px -5px rgba(255, 204, 0, 0.3);
            display: inline-flex;
            align-items: center;
            gap: 12px;
        }

        button[type="submit"]:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 25px -5px rgba(255, 204, 0, 0.5);
            filter: brightness(1.05);
        }
        
        button[type="submit"]:active {
            transform: translateY(1px);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                gap: 20px;
                padding: 20px;
            }
            .navbar-menu {
                flex-wrap: wrap;
                justify-content: center;
                gap: 15px;
            }
            .row {
                grid-template-columns: 1fr;
                gap: 20px;
            }
            .form-section {
                padding: 30px 20px;
            }
            .submit-area {
                padding: 30px 20px;
            }
            button[type="submit"] {
                width: 100%;
                justify-content: center;
            }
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
            <a href="login_page.jsp" class="btn btn-search fw-bold"><i class="fa-solid fa-right-to-bracket"></i> Đăng Nhập</a>
        </div>
    </div>

    <div class="main-wrapper">

        <%
            String msg=(String)request.getAttribute("ERROR");
            if(msg!=null){
        %>
            <div class="error-msg">
                <i class="fa-solid fa-triangle-exclamation"></i> <%= msg %>
            </div>
        <%
            }
        %>

        <div class="container">

            <div class="header">
                <h1>Smart Auto Car Wash</h1>
                <p>Tạo tài khoản để trải nghiệm dịch vụ chăm sóc xe thông minh</p>
            </div>

            <form action="register" method="post" enctype="multipart/form-data">

                <div class="form-section">
                    <h2><i class="fa-regular fa-id-card"></i> Thông tin cá nhân</h2>
                    <div class="row">
                        <div class="form-group">
                            <label>Họ và Tên</label>
                            <div class="input-wrapper">
                                <i class="fa-regular fa-user"></i>
                                <input type="text" placeholder="Nhập họ và tên..." required name="txtfullname">
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Số điện thoại</label>
                            <div class="input-wrapper">
                                <i class="fa-solid fa-phone"></i>
                                <input type="text" placeholder="Nhập số điện thoại..." pattern="^[0-9]+$" name="txtphone" required>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <div class="form-group">
                            <label>Email</label>
                            <div class="input-wrapper">
                                <i class="fa-regular fa-envelope"></i>
                                <input type="email" placeholder="Địa chỉ email..." name="txtemail" required>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Mật khẩu</label>
                            <div class="input-wrapper">
                                <i class="fa-solid fa-lock"></i>
                                <input type="password" placeholder="Tạo mật khẩu an toàn..." name="txtpassword" required>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="form-section">
                    <h2><i class="fa-solid fa-car"></i> Thông tin phương tiện</h2>
                    <div class="row">
                        <div class="form-group">
                            <label>Biển số xe</label>
                            <div class="input-wrapper">
                                <i class="fa-solid fa-car-side"></i>
                                <input type="text" placeholder="VD: 51A-123.45" name="txtplate" required>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Hãng xe</label>
                            <select name="txtbrand" required>
                                <option value="" disabled selected>-- Chọn hãng xe --</option>
                                <option value="Toyota">Toyota</option>
                                <option value="Honda">Honda</option>
                                <option value="Kia">Kia</option>
                                <option value="Hyundai">Hyundai</option>
                                <option value="Ford">Ford</option>
                            </select>
                        </div>
                    </div>

                    <div class="row">
                        <div class="form-group">
                            <label>Dòng xe (Model)</label>
                            <div class="input-wrapper">
                                <i class="fa-solid fa-tag"></i>
                                <input type="text" placeholder="VD: Vios / Civic / CX5..." name="txtmodel" required>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Màu xe</label>
                            <div class="input-wrapper">
                                <i class="fa-solid fa-palette"></i>
                                <input type="text" placeholder="VD: Trắng / Đen..." name="txtcolor" required>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <div class="form-group">
                            <label>Ảnh tổng thể xe</label>
                            <input type="file" name="txtcarimage" accept="image/*">
                        </div>
                        <div class="form-group">
                            <label>Ảnh cận biển số</label>
                            <input type="file" name="txtplateimage" accept="image/*">
                        </div>
                    </div>
                </div>

                <div class="form-section">
                    <h2><i class="fa-solid fa-shield-halved"></i> Quyền riêng tư & Cam kết</h2>
                    
                    <label class="custom-checkbox-wrapper">
                        <input type="checkbox" name="txtchk2" required>
                        <span class="checkmark"></span>
                        Tôi đồng ý cho phép camera nhận diện biển số xe của tôi
                    </label>

                    <label class="custom-checkbox-wrapper">
                        <input type="checkbox" name="txtchk3" required>
                        <span class="checkmark"></span>
                        Tôi đã đọc và chấp nhận các điều khoản bảo mật của hệ thống
                    </label>
                </div>

                <div class="submit-area">
                    <button type="submit">
                        Tạo Tài Khoản Hệ Thống <i class="fa-solid fa-arrow-right"></i>
                    </button>
                </div>

            </form>

        </div>
    </div> 
</body>
</html>