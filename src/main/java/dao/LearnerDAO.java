package dao;

import java.util.List;
import model.Learner;

public interface LearnerDAO {
    void addLearner(Learner learner);
    Learner getLearnerById(int id);
    List<Learner> getAllLearners();
    void updateLearner(Learner learner);
    void deleteLearner(int id);
}
