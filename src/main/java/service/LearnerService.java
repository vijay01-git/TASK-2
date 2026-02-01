package service;

import dao.LearnerDAO;
import dao.impl.LearnerDAOImpl;
import model.Learner;

import java.util.List;

public class LearnerService {
    private LearnerDAO learnerDAO;

    public LearnerService() {
        this.learnerDAO = new LearnerDAOImpl();
    }

    public void addLearner(Learner learner) {
        learnerDAO.addLearner(learner);
    }

    public Learner getLearnerById(int id) {
        return learnerDAO.getLearnerById(id);
    }

    public List<Learner> getAllLearners() {
        return learnerDAO.getAllLearners();
    }

    public void updateLearner(Learner learner) {
        learnerDAO.updateLearner(learner);
    }

    public void deleteLearner(int id) {
        learnerDAO.deleteLearner(id);
    }
}
