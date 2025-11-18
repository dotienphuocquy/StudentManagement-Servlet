package model.dao;

import java.util.List;

import model.bean.NhanVien;

public class NhanVienDAO {
	private static final GenericDAO<NhanVien> genericDAO = new GenericDAO<NhanVien>(rs -> new NhanVien(
			rs.getString("idnv"), rs.getString("hoten"), rs.getString("idpb"), rs.getString("diachi")));

	public static List<NhanVien> listNhanVien() {
		String sql = "select * from nhanvien";
		return genericDAO.list(sql);
	}

	public static List<NhanVien> nhanVienPhongBan(String idpb) {
		String sql = "select * from nhanvien where idpb = ?";
		return genericDAO.list(sql, idpb);
	}

	public static List<NhanVien> timNhanVien(String searchBy, String info) {
		info = "%" + info + "%";
		// Xây dựng câu truy vấn động
		String sql = "SELECT * FROM nhanvien WHERE " + searchBy + " LIKE ?";
		return genericDAO.list(sql, info);
	}

	public static Integer chenNhanVien(NhanVien a) {
		String sql = "insert into nhanvien(idnv, hoten, idpb, diachi) values(?,?,?,?)";
		return genericDAO.add(sql, a.getIdnv(), a.getHoten(), a.getIdpb(), a.getDiachi());
	}

	public static void capNhatNhanVien(NhanVien a) {
		String sql = "update from nhanvien set hoten=?,idpb=?,diachi=? where idnv=?";
		genericDAO.updateOrDelete(sql, a.getHoten(), a.getIdpb(), a.getDiachi(), a.getIdnv());
	}

	public static void xoaNhanVien(String idnv) {
		String sql = "delete from nhanvien where idnv = ?";
		genericDAO.updateOrDelete(sql, idnv);
	}
}
