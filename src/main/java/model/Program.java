package model;

public class Program {
    private int programId;
    private String programName;
    private String description;
    private String duration;
    private double fees;
    private String startDate;
    private String status;

    public Program() {}

    public Program(int programId, String programName, String description, String duration, double fees, String startDate, String status) {
        this.programId = programId;
        this.programName = programName;
        this.description = description;
        this.duration = duration;
        this.fees = fees;
        this.startDate = startDate;
        this.status = status;
    }

    public int getProgramId() {
        return programId;
    }

    public void setProgramId(int programId) {
        this.programId = programId;
    }

    public String getProgramName() {
        return programName;
    }

    public void setProgramName(String programName) {
        this.programName = programName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getDuration() {
        return duration;
    }

    public void setDuration(String duration) {
        this.duration = duration;
    }

    public double getFees() {
        return fees;
    }

    public void setFees(double fees) {
        this.fees = fees;
    }

    public String getStartDate() {
        return startDate;
    }

    public void setStartDate(String startDate) {
        this.startDate = startDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return "Program [programId=" + programId + ", programName=" + programName + ", status=" + status + "]";
    }
}
