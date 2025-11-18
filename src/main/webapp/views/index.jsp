 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>Quản lý nhân sự phòng ban MVC - JSP</h2>
<%if(session.getAttribute("username") != null){ %>
	<!-- Nội dung khi người dùng đã đăng nhập -->
	<p>
		Xin chào, <%= session.getAttribute("username") %>!
	</p>
	<ul>
		<li><a href="NhanVien?action=xem">Xem thông tin nhân viên</a></li>
		<li><a href="PhongBan?action=xem">Xem thông tin phòng ban</a></li>
		<li><a href="NhanVien?action=tim">Tìm kiếm thông tin nhân viên</a></li>
		<li><a href="DangXuat">Đăng xuất</a></li>
	</ul>
	<%} else { %>
	<!-- Nội dung khi người dùng chưa đăng nhập -->
    <p>Chào mừng bạn đến với trang web của chúng tôi. Vui lòng <a href="DangNhap">đăng nhập</a> để xem đầy đủ chức năng.</p>
    <ul>
        <li><a href="NhanVien?action=xem">Xem thông tin nhân viên</a></li>
        <li><a href="PhongBan?action=xem">Xem thông tin phòng ban</a></li>
        <li><a href="NhanVien?action=tim">Tìm kiếm</a></li>
    </ul>
<%} %>
</body>
</html>