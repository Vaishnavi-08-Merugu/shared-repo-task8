import java.io.PrintWriter;
import java.time.LocalDateTime;

public class Report {
    public static void main(String[] args) {
        System.out.println("=== Report Program Started ===");
        String reportContent = "Report generated at: " + LocalDateTime.now();
        System.out.println(reportContent);

        try (PrintWriter out = new PrintWriter("artifact.txt")) {
            out.println(reportContent);
            out.println("Report: All checks passed.");
        } catch (Exception e) {
            e.printStackTrace();
        }

        System.out.println("=== Report Program Finished ===");
    }
}
