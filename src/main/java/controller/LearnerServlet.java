package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Learner;
import model.Program;
import service.LearnerService;
import service.ProgramService;

import java.io.IOException;
import java.util.List;

@WebServlet("/learners")
public class LearnerServlet extends HttpServlet {
    private LearnerService learnerService;
    private ProgramService programService;

    @Override
    public void init() throws ServletException {
        learnerService = new LearnerService();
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
                deleteLearner(request, response);
                break;
            default:
                listLearners(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("insert".equals(action)) {
            insertLearner(request, response);
        } else if ("update".equals(action)) {
            updateLearner(request, response);
        }
    }

    private void listLearners(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Learner> listLearners = learnerService.getAllLearners();
        request.setAttribute("listLearners", listLearners);
        request.getRequestDispatcher("/learners.jsp").forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Program> listPrograms = programService.getAllPrograms();
        request.setAttribute("listPrograms", listPrograms);
        request.getRequestDispatcher("/add-learner.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Learner existingLearner = learnerService.getLearnerById(id);
        List<Program> listPrograms = programService.getAllPrograms();
        request.setAttribute("learner", existingLearner);
        request.setAttribute("listPrograms", listPrograms);
        request.getRequestDispatcher("/edit-learner.jsp").forward(request, response);
    }

    private void insertLearner(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String experienceLevel = request.getParameter("experienceLevel");
        int enrolledProgram = Integer.parseInt(request.getParameter("enrolledProgram"));
        String enrolledDate = request.getParameter("enrolledDate");
        String enrollmentStatus = request.getParameter("enrollmentStatus");

        Learner newLearner = new Learner(0, name, email, experienceLevel, enrolledProgram, enrolledDate, enrollmentStatus);
        learnerService.addLearner(newLearner);
        response.sendRedirect("learners");
    }

    private void updateLearner(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String experienceLevel = request.getParameter("experienceLevel");
        int enrolledProgram = Integer.parseInt(request.getParameter("enrolledProgram"));
        String enrolledDate = request.getParameter("enrolledDate");
        String enrollmentStatus = request.getParameter("enrollmentStatus");

        Learner learner = new Learner(id, name, email, experienceLevel, enrolledProgram, enrolledDate, enrollmentStatus);
        learnerService.updateLearner(learner);
        response.sendRedirect("learners");
    }

    private void deleteLearner(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        learnerService.deleteLearner(id);
        response.sendRedirect("learners");
    }
}
