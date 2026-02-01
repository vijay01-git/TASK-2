package service;

import dao.ProgramDAO;
import dao.impl.ProgramDAOImpl;
import model.Program;

import java.util.List;

public class ProgramService {
    private ProgramDAO programDAO;

    public ProgramService() {
        this.programDAO = new ProgramDAOImpl();
    }

    public void addProgram(Program program) {
        programDAO.addProgram(program);
    }

    public Program getProgramById(int id) {
        return programDAO.getProgramById(id);
    }

    public List<Program> getAllPrograms() {
        return programDAO.getAllPrograms();
    }

    public void updateProgram(Program program) {
        programDAO.updateProgram(program);
    }

    public void deleteProgram(int id) {
        programDAO.deleteProgram(id);
    }
}
