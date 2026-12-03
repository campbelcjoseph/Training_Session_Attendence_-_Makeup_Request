package com.controller;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.AttendanceDAO;
import com.model.Attendance;
import com.model.Student;

@WebServlet("/AttendanceServlet")
public class AttendanceServlet extends HttpServlet {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		HttpSession session=request.getSession(false);
		Student student=null;
		if(session!=null) {
			student=(Student) session.getAttribute("student");
			
		}
		 if (student == null) {
	            response.sendRedirect("studentLogin.jsp");
	            return;
	        }

		int studentId=student.getStudentId();
		AttendanceDAO dao=new AttendanceDAO();
		
		List<Attendance> attendanceList=dao.getAttendanceByStudent(studentId);
		
		int totalSessions=0;
		int presentCount=0;
		int absentCount=0;
		
		Date today=new Date(System.currentTimeMillis());
		for(Attendance attendance : attendanceList) {
			if (attendance.getAttendanceDate().compareTo(today)<=0) {
				totalSessions++;
				if (attendance.getAttendanceStatus().equalsIgnoreCase("Present")) {
		            presentCount++;
		        }
		        else if (attendance.getAttendanceStatus().equalsIgnoreCase("Absent")) {
		            absentCount++;
		        }
				
			}
			
		}
		double percentage=0;
		
		if(totalSessions>0) {
			percentage=(presentCount*100.0)/totalSessions;
		}
		
		
		request.setAttribute("attendanceList", attendanceList);
		
		// Send summary values to JSP
        request.setAttribute("totalSessions", totalSessions);
        request.setAttribute("presentCount", presentCount);
        request.setAttribute("absentCount", absentCount);
        request.setAttribute("percentage", percentage);

		request.getRequestDispatcher("attendance.jsp").forward(request, response);
		
		
	}
	
	
	

}
