package model.bo;

import java.util.List;

import model.bean.NhanVien;
import model.dao.NhanVienDAO;

public class NhanVienBO {
	
	public static List<NhanVien> danhsach() {
		return NhanVienDAO.listNhanVien();
	}
	
	public static Integer chennhanvien(NhanVien a) {
		return NhanVienDAO.chenNhanVien(a);
	}
	
	public static void capnhatnhanvien(NhanVien a) {
		NhanVienDAO.capNhatNhanVien(a);
	}
	
	public static List<NhanVien> timkiemnhanvien(String searchBy, String info) {
		return NhanVienDAO.timNhanVien(searchBy, info);
	}
	
	public static void xoanhanvien(String idnv) {
		NhanVienDAO.xoaNhanVien(idnv);
	}
}
