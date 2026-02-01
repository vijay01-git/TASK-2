package model;

public class Learner {
    private int learnerId;
    private String name;
    private String email;
    private String experienceLevel;
    private int enrolledProgram; // programId
    private String enrolledDate;
    private String enrollmentStatus;
    
    // For joining with Program name in UI
    private String programName;

    public Learner() {}

    public Learner(int learnerId, String name, String email, String experienceLevel, int enrolledProgram, String enrolledDate, String enrollmentStatus) {
        this.learnerId = learnerId;
        this.name = name;
        this.email = email;
        this.experienceLevel = experienceLevel;
        this.enrolledProgram = enrolledProgram;
        this.enrolledDate = enrolledDate;
        this.enrollmentStatus = enrollmentStatus;
    }

    public int getLearnerId() {
        return learnerId;
    }

    public void setLearnerId(int learnerId) {
        this.learnerId = learnerId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getExperienceLevel() {
        return experienceLevel;
    }

    public void setExperienceLevel(String experienceLevel) {
        this.experienceLevel = experienceLevel;
    }

    public int getEnrolledProgram() {
        return enrolledProgram;
    }

    public void setEnrolledProgram(int enrolledProgram) {
        this.enrolledProgram = enrolledProgram;
    }

    public String getEnrolledDate() {
        return enrolledDate;
    }

    public void setEnrolledDate(String enrolledDate) {
        this.enrolledDate = enrolledDate;
    }

    public String getEnrollmentStatus() {
        return enrollmentStatus;
    }

    public void setEnrollmentStatus(String enrollmentStatus) {
        this.enrollmentStatus = enrollmentStatus;
    }

    public String getProgramName() {
        return programName;
    }

    public void setProgramName(String programName) {
        this.programName = programName;
    }

    @Override
    public String toString() {
        return "Learner [learnerId=" + learnerId + ", name=" + name + ", status=" + enrollmentStatus + "]";
    }
}
