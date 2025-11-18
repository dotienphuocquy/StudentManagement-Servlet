<%@ page import="model.bean.PhongBan" %>
<%@ page import="java.util.List" %>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách phòng ban</title>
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
    <h2 style="text-align: center;">Danh sách phòng ban</h2>
            <!-- Hiển thị thông báo -->
        <% 
        	String message = (String)request.getAttribute("message");
            if (message != null && message.equals("thanhcong")) { 
        %>
            <h3 style="text-align: center;">Cập nhật thành công</h3>
        <% 
            } 
        %>

    
    <table>
        <thead>
            <tr>
                <th>ID Phòng Ban</th>
                <th>Tên Phòng Ban</th>
                <th>Mô tả</th>
                <%if(session.getAttribute("username") != null){ %>
                	<th>Hành động</th>
                <%} %>
            </tr>
        </thead>
        <tbody>
            <%
                List<PhongBan> danhSachPhongBan = (List<PhongBan>) request.getAttribute("danhsachphongban");
                if (danhSachPhongBan != null && !danhSachPhongBan.isEmpty()) {
                    for (PhongBan pb : danhSachPhongBan) {
            %>
            <tr>
                <td><%= pb.getIdpb() %></td>
                <td><%= pb.getTenpb() %></td>
                <td><%= pb.getMota() %></td>
                <%if(session.getAttribute("username") != null) {%>
	                <td>
	                    <!-- Form sửa -->
	                    <form action="PhongBan?action=capnhat" method="post" style="display: inline;">
	                        <input type="hidden" name="idpb" value="<%= pb.getIdpb() %>">
	                        <button type="submit" class="btn">Cập nhật</button>
	                    </form>
	                </td>
                <%} %>
            </tr>	
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="4" style="text-align: center;">Không có dữ liệu</td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>
</body>
</html>
