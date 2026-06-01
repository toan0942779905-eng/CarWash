<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="model.Car, model.User, java.util.ArrayList"%>
<%
    // Bảo vệ trang bằng Session
    User user = (User) session.getAttribute("USER");
    if (user == null) {
        response.sendRedirect("login_page.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Phương Tiện - CarWash Pro</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    
    <style>
        /* ĐỒNG BỘ THEME BLACK & YELLOW */
        :root {
            --bg-main: #0a0b0d;
            --bg-card: #14161a;
            --border-color: #2a2d35;
            --yellow-accent: #ffcc00;
            --yellow-glow: rgba(255, 204, 0, 0.4);
            --text-main: #e0e4e8;
            --text-muted: #8a919e;
        }

        body { 
            background-color: var(--bg-main); 
            color: var(--text-main); 
            font-family: 'Plus Jakarta Sans', sans-serif; 
            padding: 40px 0;
        }

        /* Class màu vàng đồng bộ */
        .text-yellow { color: var(--yellow-accent) !important; }

        .btn-link-back {
            color: var(--text-muted);
            text-decoration: none;
            font-weight: 600;
            transition: 0.3s;
        }
        .btn-link-back:hover { color: var(--yellow-accent); }

        .card-custom {
            background-color: var(--bg-card);
            border: 1px solid var(--border-color);
            border-radius: 16px;
            padding: 25px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
            height: 100%;
        }

        /* Tùy chỉnh ô Input */
        .form-label { color: var(--text-muted); font-weight: 600; font-size: 0.9rem; margin-bottom: 8px; }
        .form-control {
            background-color: #0d0f12;
            border: 1px solid var(--border-color);
            color: #fff !important; 
            padding: 12px 15px;
            border-radius: 8px;
        }
        .form-control:focus {
            background-color: #1a1c23;
            border-color: var(--yellow-accent);
            color: #fff;
            box-shadow: 0 0 8px var(--yellow-glow);
        }
        .form-control::placeholder { color: #4a515e; }

        /* Các nút bấm tông Vàng - Đen */
        .btn-primary-custom {
            background-color: var(--yellow-accent);
            color: #000;
            font-weight: 700;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            transition: 0.3s;
            width: 100%;
        }
        .btn-primary-custom:hover { background-color: #ffda33; box-shadow: 0 0 15px var(--yellow-glow); transform: scale(1.02); }
        .btn-search { width: auto; }

        /* ĐÃ THU NHỎ NÚT THAO TÁC */
        .btn-action { 
            padding: 4px 10px; 
            font-size: 0.8rem; 
            border-radius: 6px; 
            font-weight: 600; 
            text-decoration: none; 
            display: inline-block; 
            transition: 0.3s; 
        }
        .btn-edit { background-color: rgba(255, 204, 0, 0.1); color: var(--yellow-accent); border: 1px solid var(--yellow-accent); cursor: pointer; }
        .btn-edit:hover { background-color: var(--yellow-accent); color: #000; }
        .btn-delete { background-color: rgba(255, 77, 77, 0.1); color: #ff4d4d; border: 1px solid #ff4d4d; }
        .btn-delete:hover { background-color: #ff4d4d; color: #fff; }

        /* TÙY CHỈNH BẢNG - ĐÃ THU NHỎ FONT VÀ PADDING CỘT */
        .table { --bs-table-bg: transparent; color: var(--text-main); margin-top: 15px; font-size: 0.85rem; }
        .table thead th { 
            background-color: #1d1f24 !important; 
            color: var(--yellow-accent) !important; 
            font-size: 0.75rem; /* Chữ tiêu đề nhỏ hơn */
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border: none;
            padding: 12px 10px; /* Giảm khoảng trống */
            white-space: nowrap;
        }
        .table tbody td { 
            color: #ffffff !important; 
            border-bottom: 1px solid var(--border-color) !important; 
            padding: 12px 10px; /* Giảm khoảng trống */
            vertical-align: middle;
        }
        .table tbody tr:hover td { background-color: rgba(255,204,0,0.05) !important; }

        /* Biển số xe nổi bật - Đã thu gọn lại */
        .plate-badge {
            background-color: var(--yellow-accent);
            color: #000;
            font-weight: 800;
            padding: 4px 8px; /* Giảm khoảng trống */
            font-size: 0.85rem; /* Font chữ nhỏ hơn */
            border-radius: 6px;
            display: inline-block;
            letter-spacing: 0.5px;
            white-space: nowrap;
        }
    </style>
    
    <script>
        function fillToForm(id, plate, brand, model, color) {
            document.getElementById('vId').value = id;
            document.getElementById('plate').value = plate;
            document.getElementById('brand').value = brand;
            document.getElementById('model').value = model;
            document.getElementById('color').value = color;
            
            let btn = document.getElementById('btnSubmit');
            btn.name = "action";
            btn.value = "update";
            btn.innerText = "Cập nhật thông tin xe";
            
            document.getElementById('formTitle').innerHTML = "<i class='fa-solid fa-gear me-2'></i>Chỉnh Sửa Xe";
        }
    </script>
</head>
<body>

    <div class="container">
        <div class="d-flex flex-wrap justify-content-between align-items-end mb-4">
            <div>
                <a href="${pageContext.request.contextPath}/index.jsp" class="btn-link-back d-block mb-3"><i class="fa-solid fa-arrow-left me-2"></i>Quay lại trang chủ</a>
                <h2 class="fw-bold mb-2 text-yellow"><i class="fa-solid fa-car-side me-3"></i>Quản Lý Danh Sách Xe</h2>
                <p class="text-light mb-0">Xin chào, <strong class="text-yellow"><%= user.getFullname()%></strong>. Dưới đây là danh sách phương tiện được liên kết với hồ sơ của bạn.</p>
            </div>
            
            <form action="search" method="GET" class="d-flex mt-3 mt-lg-0" style="width: 100%; max-width: 350px;">
                <input type="text" name="txt" class="form-control me-2" placeholder="Tìm biển số, hãng xe..." required>
                <button type="submit" class="btn-primary-custom btn-search"><i class="fa-solid fa-magnifying-glass"></i></button>
            </form>
        </div>

        <div class="row g-4">
            <div class="col-lg-4">
                <div class="card-custom">
                    <h5 id="formTitle" class="fw-bold text-yellow mb-4"><i class="fa-solid fa-plus me-2"></i>Đăng Ký Xe Mới</h5>
                    
                    <form action="cars" method="POST">
                        <input type="hidden" id="vId" name="vehicleId" />

                        <div class="mb-3">
                            <label for="plate" class="form-label">Biển số xe:</label>
                            <input type="text" id="plate" name="licensePlate" class="form-control" placeholder="VD: 30A-111.22" required />
                        </div>

                        <div class="mb-3">
                            <label for="brand" class="form-label">Hãng xe (Brand):</label>
                            <input type="text" id="brand" name="brand" class="form-control" placeholder="VD: Toyota, Honda, BMW" required />
                        </div>

                        <div class="mb-3">
                            <label for="model" class="form-label">Dòng xe (Model):</label>
                            <input type="text" id="model" name="model" class="form-control" placeholder="VD: Vios, Civic, X5" required />
                        </div>

                        <div class="mb-4">
                            <label for="color" class="form-label">Màu sơn xe:</label>
                            <input type="text" id="color" name="color" class="form-control" placeholder="VD: Trắng, Đen, Đỏ" required />
                        </div>

                        <button type="submit" id="btnSubmit" name="action" value="add" class="btn-primary-custom">Đăng Ký Xe</button>
                    </form>
                </div>
            </div>

            <div class="col-lg-8">
                <div class="card-custom">
                    <%
                        ArrayList<Car> list = (ArrayList<Car>) request.getAttribute("CAR_LIST");
                        int totalCars = (list != null) ? list.size() : 0;
                    %>
                    <div class="d-flex align-items-center mb-4">
                        <h5 class="fw-bold text-yellow mb-0 text-capitalize">Phương tiện đã liên kết</h5>
                        <span class="badge bg-secondary ms-3 px-3 py-2 rounded-pill"><%= totalCars%>&nbsp; Xe</span>
                    </div>

                    <div class="table-responsive">
                        <table class="table align-middle">
                            <thead>
                                <tr>
                                    <th>Mã Xe</th>
                                    <th>Biển Số Xe</th>
                                    <th>Hãng Xe</th>
                                    <th>Dòng Xe</th>
                                    <th>Màu Sắc</th>
                                    <th>Ngày Đăng Ký</th>
                                    <th class="text-center">Thao Tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    if (list != null && !list.isEmpty()) {
                                        for (Car c : list) {
                                %>
                                <tr>
                                    <td class="fw-bold" style="color: var(--text-muted) !important;">#<%= c.getId()%></td>
                                    <td><span class="plate-badge"><%= c.getLicensePlate()%></span></td>
                                    <td class="fw-bold"><%= c.getBrand()%></td>
                                    <td><%= c.getModel()%></td>
                                    <td><%= c.getColor()%></td>
                                    <td style="color: var(--text-muted) !important; white-space: nowrap;"><%= c.getCreatedAt()%></td>
                                    <td class="text-center">
                                        <div class="d-flex justify-content-center gap-2">
                                            <button type="button" class="btn-action btn-edit" onclick="fillToForm('<%= c.getId()%>', '<%= c.getLicensePlate()%>', '<%= c.getBrand()%>', '<%= c.getModel()%>', '<%= c.getColor()%>')">Sửa</button>
                                            <a href="cars?action=delete&vehicleId=<%= c.getId()%>" class="btn-action btn-delete" onclick="return confirm('Bạn chắc chắn muốn hủy liên kết phương tiện <%= c.getLicensePlate()%>?');">Xóa</a>
                                        </div>
                                    </td>
                                </tr>
                                <%
                                        }
                                    } else {
                                %>
                                <tr>
                                    <td colspan="7" class="text-center py-5" style="color: var(--text-muted) !important;">
                                        <i class="fa-solid fa-car-burst fa-2x mb-3 d-block"></i>
                                        Hệ thống chưa ghi nhận phương tiện nào.<br>
                                        Vui lòng sử dụng biểu mẫu bên cạnh để thêm xe!
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>