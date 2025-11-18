<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tìm kiếm thông tin nhân viên</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f7f9fc;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            background: #ffffff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            width: 400px;
            text-align: center;
        }
        h3 {
            color: #333;
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin: 10px 0;
            color: #555;
        }
        input[type="text"] {
            width: calc(100% - 20px);
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }
        input[type="radio"] {
            margin-right: 10px;
        }
        .buttons {
            margin-top: 20px;
        }
        button {
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            font-size: 14px;
            cursor: pointer;
            margin: 5px;
        }
        button[type="submit"] {
            background-color: #007bff;
            color: #fff;
        }
        button[type="submit"]:hover {
            background-color: #0056b3;
        }
        button[type="reset"] {
            background-color: #f0f0f0;
            color: #555;
        }
        button[type="reset"]:hover {
            background-color: #e0e0e0;
        }
    </style>
</head>
<body>
    <div class="container">
        <form method="POST" action="NhanVien?action=tim">
            <h3>Tìm Kiếm Thông Tin Nhân Viên</h3>
            <div>
                <label><input type="radio" name="searchBy" value="idnv"> IDNV</label>
                <label><input type="radio" name="searchBy" value="hoten"> Họ tên</label>
                <label><input type="radio" name="searchBy" value="diachi"> Địa chỉ</label>
            </div>
            <div>
                <label for="info">Nhập vào thông tin:</label>
                <input type="text" id="info" name="info" placeholder="Nhập thông tin cần tìm...">
            </div>
            <div class="buttons">
                <button type="submit">OK</button>
                <button type="reset">Reset</button>
    			<a href="javascript:history.back()" class="button">Quay lại</a>
            </div> 
        </form>
    </div>
    
</body>
</html>
