package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.bo.NhanVienBO;
import model.bo.PhongBanBO;

/**
 * Servlet implementation class PhongBan
 */
@WebServlet("/PhongBan")
public class PhongBan extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public PhongBan() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String action = request.getParameter("action");
		if (action.equals("xem")) {
			List<model.bean.PhongBan> danhsachphongban = PhongBanBO.listPhongBan();
			request.setAttribute("danhsachphongban", danhsachphongban);
			
			String message = request.getParameter("message");
			
			if(message != null) {
				request.setAttribute("message", message);
			}
			
			RequestDispatcher dispatcher = request.getRequestDispatcher("/views/phongban/danhsach.jsp");
	        dispatcher.forward(request, response);
		} else if (request.getSession().getAttribute("username") != null) {
			
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String action = request.getParameter("action");
		if(request.getSession().getAttribute("username") != null) {
			if(action.equals("capnhat")) {
				String idpb = request.getParameter("idpb");
				
				model.bean.PhongBan a = PhongBanBO.phongBan(idpb);
				
				request.setAttribute("idpb", a.getIdpb());
				request.setAttribute("tenpb", a.getTenpb());
				request.setAttribute("mota", a.getMota());
				
				RequestDispatcher dispatcher = request.getRequestDispatcher("/views/phongban/capnhat.jsp");
		        dispatcher.forward(request, response);
			}	
			else if(action.equals("capnhatphongban")) {
				String idpb = request.getParameter("idpb");
				String tenpb = request.getParameter("tenpb");
				String mota = request.getParameter("mota");
				
				PhongBanBO.capNhatPhongBan(new model.bean.PhongBan(idpb, tenpb, mota));
				
				response.sendRedirect(request.getContextPath() + "/PhongBan?action=xem&&message=thanhcong");
			}
		}
	}

}
