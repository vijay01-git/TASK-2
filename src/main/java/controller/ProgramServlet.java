package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Program;
import service.ProgramService;

import java.io.IOException;
import java.util.List;

@WebServlet("/programs")
public class ProgramServlet extends HttpServlet {
    private ProgramService programService;

    @Override
    public void init() throws ServletException {
        programService = new ProgramService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                showNewForm(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "delete":
                deleteProgram(request, response);
                break;
            default:
                listPrograms(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("insert".equals(action)) {
            insertProgram(request, response);
        } else if ("update".equals(action)) {
            updateProgram(request, response);
        }
    }

    private void listPrograms(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Program> listPrograms = programService.getAllPrograms();
        request.setAttribute("listPrograms", listPrograms);
        request.getRequestDispatcher("/programs.jsp").forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/add-program.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Program existingProgram = programService.getProgramById(id);
        request.setAttribute("program", existingProgram);
        request.getRequestDispatcher("/edit-program.jsp").forward(request, response);
    }

    private void insertProgram(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String duration = request.getParameter("duration");
        double fees = 0.0;
        try { fees = Double.parseDouble(request.getParameter("fees")); } catch (Exception e) {}
        String startDate = request.getParameter("startDate");
        String status = request.getParameter("status");

        Program newProgram = new Program(0, name, description, duration, fees, startDate, status);
        programService.addProgram(newProgram);
        response.sendRedirect("programs");
    }

    private void updateProgram(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String duration = request.getParameter("duration");
        double fees = 0.0;
        try { fees = Double.parseDouble(request.getParameter("fees")); } catch (Exception e) {}
        String startDate = request.getParameter("startDate");
        String status = request.getParameter("status");

        Program program = new Program(id, name, description, duration, fees, startDate, status);
        programService.updateProgram(program);
        response.sendRedirect("programs");
    }

    private void deleteProgram(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        programService.deleteProgram(id);
        response.sendRedirect("programs");
    }
}
