package model.dao;

import java.util.List;

import model.bean.PhongBan;

public class PhongBanDAO {
	private static final GenericDAO<PhongBan> genericDAO = new GenericDAO<PhongBan>(
			rs -> new PhongBan(rs.getString("idpb"), rs.getString("tenpb"), rs.getString("mota")));
	
	public static List<PhongBan> listPhongBan(){
		String sql = "select * from phongban";
		return genericDAO.list(sql);
	}
	
	public static PhongBan phongBan(String idpb) {
		String sql = "select * from phongban where idpb = ?";
		return genericDAO.list(sql, idpb).get(0);
	}
	
	public static void capNhatPhongBan(PhongBan a) {
		String sql = "update from phongban set tenpb=?,mota=? where idpb=?";
		genericDAO.updateOrDelete(sql, a.getTenpb(), a.getMota(), a.getIdpb());
	}
}
