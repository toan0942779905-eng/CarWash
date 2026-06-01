<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đổi Mật Khẩu - CAR WASH PRO</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">

    <style>
        /* BẢNG MÀU ĐEN - VÀNG ĐỒNG BỘ 100% VỚI TRANG ĐĂNG NHẬP */
        :root {
            --bg-main: #0a0b0d; 
            --bg-card: #14161a; 
            --border-color: #2a2d35; 
            --yellow-accent: #ffcc00; 
            --yellow-glow: rgba(255, 204, 0, 0.4); 
            --text-main: #e0e4e8;
        }

        body {
            background: radial-gradient(circle at center, #111317 0%, #050608 100%);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            overflow: hidden;
            position: relative;
        }

        /* Hạt bụi vàng lấp lánh phía sau nền */
        body::before {
            content: "";
            position: absolute;
            width: 100%;
            height: 100%;
            background-image: 
                radial-gradient(rgba(255, 204, 0, 0.1) 1px, transparent 1px),
                radial-gradient(rgba(255, 204, 0, 0.05) 2px, transparent 2px);
            background-size: 80px 80px, 120px 120px;
            background-position: 0 0, 40px 40px;
            opacity: 0.7;
            z-index: 0;
        }

        /* Khối card Đen nhám viền Vàng Gold */
        .login-card {
            background: var(--bg-card);
            border: 1.5px solid var(--yellow-accent);
            border-radius: 24px;
            box-shadow: 0 0 30px var(--yellow-glow), inset 0 0 10px rgba(255, 255, 255, 0.02);
            width: 100%;
            max-width: 420px;
            padding: 40px 35px;
            color: #ffffff;
            position: relative;
            z-index: 1;
        }

        .car-icon {
            font-size: 3.5rem;
            background: linear-gradient(135deg, #fff3b3, var(--yellow-accent), #b38f00);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 15px;
            filter: drop-shadow(0 2px 8px rgba(255, 204, 0, 0.4));
        }

        .title-glow {
            font-weight: 800;
            letter-spacing: 2px;
            color: var(--yellow-accent);
            text-shadow: 0 0 10px var(--yellow-glow);
        }

        /* Thiết kế input gạch ngang dưới chân */
        .input-group {
            border-bottom: 1.5px solid rgba(255, 204, 0, 0.4);
            transition: border-color 0.3s ease;
        }
        
        .input-group:focus-within {
            border-bottom: 1.5px solid var(--yellow-accent);
        }

        .input-group-text {
            background-color: transparent !important;
            border: none !important;
            border-radius: 0;
            color: var(--yellow-accent) !important;
            padding-left: 5px;
        }

        .form-control {
            background-color: transparent !important;
            border: none !important;
            border-radius: 0;
            color: var(--text-main) !important;
            box-shadow: none !important;
            font-size: 15px;
            padding-left: 10px;
        }

        .form-control::placeholder {
            color: #5a6170 !important;
        }

        /* Nút bấm dạng kén thon dài màu Gold Gradient */
        .btn-login {
            background: linear-gradient(to right, #b38f00, var(--yellow-accent), #b38f00);
            background-size: 200% auto;
            border: none;
            border-radius: 50px; 
            padding: 14px;
            font-weight: 800;
            letter-spacing: 2px;
            color: #000000 !important;
            transition: 0.4s;
            box-shadow: 0 4px 15px rgba(255, 204, 0, 0.3);
        }

        .btn-login:hover {
            background-position: right center;
            box-shadow: 0 4px 25px var(--yellow-glow);
            transform: scale(1.02);
        }

        .text-neon {
            color: var(--yellow-accent) !important;
            font-weight: 600;
            transition: opacity 0.2s ease;
        }
        
        .text-neon:hover {
            color: #ffda33 !important;
            text-shadow: 0 0 8px var(--yellow-glow);
        }

        /* Khối alert lỗi tiệp màu hệ thống tối */
        .custom-alert-error {
            color: #e74c3c; 
            background-color: #241a1a; 
            border: 1px solid rgba(231, 76, 60, 0.3);
            padding: 10px; 
            border-radius: 12px; 
            margin-bottom: 20px; 
            text-align: center; 
            font-size: 14px;
            font-weight: 500;
        }
    </style>
</head>
<body>

    <div class="login-card">
        <div class="text-center">
            <i class="fa-solid fa-car-side car-icon"></i>
            <h3 class="title-glow mb-1">ĐỔI MẬT KHẨU</h3>
            <p class="text-light opacity-75 mb-4">Thiết lập mã bảo mật mới cho tài khoản</p>
        </div>

        <%-- HIỂN THỊ THÔNG BÁO LỖI BẰNG JAVA THUẦN (Đã gỡ JSTL) --%>
        <%
            String errorMessage = (String) request.getAttribute("ERROR");
            if (errorMessage != null && !errorMessage.trim().isEmpty()) {
        %>
            <div class="custom-alert-error">
                <i class="fa-solid fa-triangle-exclamation me-2"></i><%= errorMessage %>
            </div>
        <%
            }
        %>

        <%-- Đường dẫn submit chuẩn chỉnh lên Servlet --%>
        <form action="ChangePasswordServlet" method="POST">
            
            <div class="input-group mb-4">
                <span class="input-group-text"><i class="fa-solid fa-lock"></i></span>
                <input type="password" class="form-control" name="oldPassword" placeholder="Mật khẩu cũ hiện tại" required>
            </div>
            
            <div class="input-group mb-4">
                <span class="input-group-text"><i class="fa-solid fa-key"></i></span>
                <input type="password" class="form-control" name="newPassword" placeholder="Mật khẩu mới" required>
            </div>

            <div class="input-group mb-5">
                <span class="input-group-text"><i class="fa-solid fa-shield-halved"></i></span>
                <input type="password" class="form-control" name="confirmPassword" placeholder="Xác nhận lại mật khẩu mới" required>
            </div>
            
            <div class="d-grid">
                <button type="submit" class="btn btn-login">XÁC NHẬN CẬP NHẬT</button>
            </div>
        </form>

        <div class="text-center mt-4">
            <p class="mb-0 text-light opacity-50">
                <a href="profile.jsp" class="text-neon text-decoration-none"><i class="fa-solid fa-arrow-left me-1"></i> Quay lại</a>
            </p>
        </div>
    </div>

</body>
</html>