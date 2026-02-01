package dao;

import java.util.List;
import model.Program;

public interface ProgramDAO {
    void addProgram(Program program);
    Program getProgramById(int id);
    List<Program> getAllPrograms();
    void updateProgram(Program program);
    void deleteProgram(int id);
}
