<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="model.Car, java.util.ArrayList"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kết quả tìm kiếm - CarWash Pro</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --bg-main: #0a0b0d;
            --bg-card: #14161a;
            --border-color: #2a2d35;
            --yellow-accent: #ffcc00;
            --text-main: #e0e4e8;
            --text-muted: #8a919e;
        }

        body { 
            background-color: var(--bg-main); 
            color: var(--text-main); 
            font-family: 'Plus Jakarta Sans', sans-serif; 
            padding: 40px 0;
        }

        .card-custom {
            background-color: var(--bg-card);
            border: 1px solid var(--border-color);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        }

        /* Tùy chỉnh bảng - ÉP NỀN TỐI VÀ CHỮ SÁNG */
        .table { 
            --bs-table-bg: transparent; /* Xóa nền trắng mặc định của Bootstrap */
            color: var(--text-main); 
            margin-top: 20px; 
        }
        .table thead th { 
            background-color: #1d1f24 !important; 
            color: var(--yellow-accent) !important; 
            text-transform: uppercase; 
            font-size: 0.8rem; 
            letter-spacing: 1px;
            padding: 15px; 
            border: none;
        }
        .table tbody td { 
            background-color: transparent !important; /* Đảm bảo nền trong suốt */
            color: var(--text-main) !important; /* Đảm bảo chữ màu sáng */
            padding: 18px 15px; 
            border-bottom: 1px solid var(--border-color) !important; 
        }
        .table tbody tr:hover td { 
            background-color: rgba(255,204,0,0.05) !important; 
        }

        /* Nút quay lại */
        .btn-back {
            color: var(--text-muted);
            text-decoration: none;
            font-weight: 600;
            transition: 0.3s;
            margin-bottom: 20px;
            display: inline-block;
        }
        .btn-back:hover { color: var(--yellow-accent); }
    </style>
</head>
<body>
    <div class="container">
        <a href="cars" class="btn-back"><i class="fa-solid fa-arrow-left me-2"></i>Quay lại danh sách xe</a>
        
        <div class="card-custom">
            <h2 class="fw-bold mb-4">
                <i class="fa-solid fa-magnifying-glass text-yellow me-3"></i>
                Kết quả tìm kiếm cho: <span class="text-yellow">"<%= request.getAttribute("KEYWORD") %>"</span>
            </h2>

            <div class="table-responsive">
                <table class="table align-middle">
                    <thead>
                        <tr>
                            <th>Biển Số Xe</th>
                            <th>Hãng Xe</th>
                            <th>Dòng Xe</th>
                            <th>Màu xe</th>
                            <th>Ngày tạo hồ sơ</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            ArrayList<Car> results = (ArrayList<Car>) request.getAttribute("SEARCH_RESULT");
                            if (results != null && !results.isEmpty()) {
                                for (Car c : results) {
                        %>
                        <tr>
                            <td class="fw-bold"><%= c.getLicensePlate() %></td>
                            <td><%= c.getBrand() %></td>
                            <td><%= c.getModel() %></td>
                            <td><%= c.getColor() %></td>
                            <td style="color: var(--text-muted) !important;"><%= c.getCreatedAt() %></td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="5" class="text-center py-5" style="color: var(--text-muted) !important;">
                                <i class="fa-solid fa-box-open fa-2x mb-3 d-block"></i>
                                Không tìm thấy xe nào khớp với từ khóa của bạn.
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>