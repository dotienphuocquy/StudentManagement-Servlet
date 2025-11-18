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
 * Servlet implementation class NhanVien
 */
@WebServlet("/NhanVien")
public class NhanVien extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public NhanVien() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = request.getParameter("action");
		if (action.equals("xem")) {
			List<model.bean.NhanVien> danhsachnhanvien = NhanVienBO.danhsach();
			request.setAttribute("danhsachnhanvien", danhsachnhanvien);

			String message = request.getParameter("message");
			if (message != null) {
				request.setAttribute("message", message);
			}

			RequestDispatcher dispatcher = request.getRequestDispatcher("/views/nhanvien/danhsach.jsp");
			dispatcher.forward(request, response);
		} else if (action.equals("tim")) {
			RequestDispatcher dispatcher = request.getRequestDispatcher("/views/nhanvien/timkiem.jsp");
			dispatcher.forward(request, response);
		} else if (request.getSession().getAttribute("username") != null) {
			if (action.equals("chen")) {
				List<model.bean.PhongBan> danhsachphongban = PhongBanBO.listPhongBan();

				request.setAttribute("danhSachPhongBan", danhsachphongban);

				String message = request.getParameter("message");
				if (message != null) {
					request.setAttribute("message", message);
				}

				RequestDispatcher dispatcher = request.getRequestDispatcher("/views/nhanvien/chen.jsp");
				dispatcher.forward(request, response);
			}
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = request.getParameter("action");
		if (action.equals("tim")) {
			String searchBy = request.getParameter("searchBy");
			String info = request.getParameter("info");
			if (searchBy != null && info != null) {
				List<model.bean.NhanVien> danhsachnhanvien = NhanVienBO.timkiemnhanvien(searchBy, info);
				request.setAttribute("danhsachnhanvien", danhsachnhanvien);

				RequestDispatcher dispatcher = request.getRequestDispatcher("/views/nhanvien/danhsach.jsp");
				dispatcher.forward(request, response);
			}
		} else if (request.getSession().getAttribute("username") != null) {
			if (action.equals("chen")) {
				String idnv = request.getParameter("idnv");
				String hoten = request.getParameter("hoten");
				String idpb = request.getParameter("idpb");
				String diachi = request.getParameter("diachi");

				model.bean.NhanVien a = new model.bean.NhanVien(idnv, hoten, idpb, diachi);

				if (NhanVienBO.chennhanvien(a) != null) {
					response.sendRedirect(request.getContextPath() + "/NhanVien?action=chen&&message=thanhcong");
				} else {
					response.sendRedirect(request.getContextPath() + "/NhanVien?action=chen&&message=thatbai");
				}
			} else if (action.equals("xoa")) {
				String idnv = request.getParameter("idnv");

				NhanVienBO.xoanhanvien(idnv);

				response.sendRedirect(request.getContextPath() + "/NhanVien?action=xem&&message=thanhcong");
			}
		}
	}

}
