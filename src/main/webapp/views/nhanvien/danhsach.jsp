<%@ page import="model.bean.NhanVien" %>
<%@ page import="java.util.List" %>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách nhân viên</title>
    <style>
        table {
            width: 80%;
            border-collapse: collapse;
            margin: 20px auto;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
        }
        .btn {
            display: inline-block;
            padding: 8px 12px;
            margin: 10px auto;
            text-align: center;
            font-size: 14px;
            color: #fff;
            background-color: #007bff;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        .btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
	<a href="<%=request.getContextPath() %>" class="btn">Quay lại</a>
    <% if (session.getAttribute("username") != null) { %>
        <a href="NhanVien?action=chen" class="btn">Thêm Nhân Viên</a>
    <% } %>	
    <h2 style="text-align: center;">Danh sách nhân viên</h2>
        <!-- Hiển thị thông báo -->
        <% 
        	String message = (String)request.getAttribute("message");
            if (message != null && message.equals("thanhcong")) { 
        %>
            <h3 style="text-align: center;">Xóa thành công</h3>
        <% 
            } 
        %>
    <table>
        <thead>
            <tr>
                <th>ID Nhân Viên</th>
                <th>Họ Tên</th>
                <th>ID Phòng Ban</th>
                <th>Địa Chỉ</th>
                <% if (session.getAttribute("username") != null) { %>
                    <th>Hành động</th>
                <% } %>
            </tr>
        </thead>
        <tbody>
            <%
                List<NhanVien> danhSachNhanVien = (List<NhanVien>) request.getAttribute("danhsachnhanvien");
                if (danhSachNhanVien != null && !danhSachNhanVien.isEmpty()) {
                    for (NhanVien nv : danhSachNhanVien) {
            %>
            <tr>
                <td><%= nv.getIdnv() %></td>
                <td><%= nv.getHoten() %></td>
                <td><%= nv.getIdpb() %></td>
                <td><%= nv.getDiachi() %></td>
                <% if (session.getAttribute("username") != null) { %>
                <td>
                    <!-- Form xóa -->
                    <form action="NhanVien?action=xoa" method="post" style="display: inline;">
                        <input type="hidden" name="idnv" value="<%= nv.getIdnv() %>">
                        <button type="submit" class="btn" style="background-color: #dc3545;" onclick="return confirm('Bạn có chắc chắn muốn xóa?')">Xóa</button>
                    </form>
                </td>
                <% } %>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <% if (session.getAttribute("username") != null) { %>
                    <td colspan="5" style="text-align: center;">Không có dữ liệu</td>
                <% } else { %>
                    <td colspan="4" style="text-align: center;">Không có dữ liệu</td>
                <% } %>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>
</body>
</html>