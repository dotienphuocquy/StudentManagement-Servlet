<%@ page import="model.bean.PhongBan" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chèn Thông Tin Nhân Viên</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            padding: 20px 40px;
            width: 400px;
        }

        .message {
            text-align: center;
            margin-bottom: 20px;
            padding: 10px;
            border-radius: 5px;
        }

        .success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }

        input, select {
            width: 100%;
            padding: 8px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
        }

        input:focus, select:focus {
            border-color: #007bff;
            outline: none;
        }

        .buttons {
            display: flex;
            justify-content: space-between;
        }

        input[type="submit"], input[type="reset"] {
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
        }

        input[type="submit"] {
            background-color: #007bff;
            color: white;
            transition: background-color 0.3s;
        }

        input[type="submit"]:hover {
            background-color: #0056b3;
        }

        input[type="reset"] {
            background-color: #6c757d;
            color: white;
            transition: background-color 0.3s;
        }

        input[type="reset"]:hover {
            background-color: #5a6268;
        }

        .back-btn {
            display: inline-block;
            margin-bottom: 15px;
            padding: 8px 15px;
            background-color: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            text-align: center;
            transition: background-color 0.3s;
        }

        .back-btn:hover {
            background-color: #5a6268;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Hiển thị thông báo -->
        <% 
            if (request.getAttribute("message") != null) { 
        %>
            <div class="message success"><%=request.getAttribute("message") %></div>
        <% 
            } 
        %>

        <!-- Nút Quay lại -->
        <a href="NhanVien?action=xem" class="back-btn">Quay lại</a>

        <!-- Form nhập thông tin -->
        <form action="NhanVien?action=chen" method="post">
            <h2>Chèn Thông Tin Nhân Viên</h2>
            
            <div>
                <label for="idnv">ID Nhân Viên</label>
                <input type="text" id="idnv" name="idnv" required>
            </div>  

            <div>
                <label for="hoten">Họ Tên</label>
                <input type="text" id="hoten" name="hoten" required>
            </div>
            
            <div>
                <label for="idpb">ID Phòng Ban</label>
                <select id="idpb" name="idpb" required>
                    <% 
                        // Lấy danh sách phòng ban từ request
                        List<PhongBan> danhSachPhongBan = (List<PhongBan>) request.getAttribute("danhSachPhongBan");
                        if (danhSachPhongBan != null) {
                            for (PhongBan pb : danhSachPhongBan) {
                    %>
                        <option value="<%= pb.getIdpb() %>"><%= pb.getIdpb() %></option>
                    <% 
                            }
                        }
                    %>
                </select>
            </div>

            <div>
                <label for="diachi">Địa Chỉ</label>
                <input type="text" id="diachi" name="diachi" required>
            </div>
            
            <div class="buttons">
                <input type="submit" value="Lưu">
                <input type="reset" value="Nhập Lại">
            </div>
        </form>
    </div>
</body>
</html>
