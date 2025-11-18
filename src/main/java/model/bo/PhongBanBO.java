package model.bo;

import java.util.List;

import model.bean.PhongBan;
import model.dao.GenericDAO;
import model.dao.PhongBanDAO;

public class PhongBanBO {
	
	public static List<PhongBan> listPhongBan(){
		return PhongBanDAO.listPhongBan();
	}
	
	public static PhongBan phongBan(String idpb) {
		return PhongBanDAO.phongBan(idpb);
	}
	
	public static void capNhatPhongBan(PhongBan a) {
		PhongBanDAO.capNhatPhongBan(a);
	}
}
