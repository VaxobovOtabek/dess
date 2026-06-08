// Java - Multithreading va Locking mexanizmi (Baseline)
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;

public class JavaHighLoadBaseline {
    private static final int TOTAL_REQUESTS = 100000;

    public static void main(String[] args) throws InterruptedException {
        // Cheklangan oqimlar puli (Har bir oqim ~1MB RAM oladi)
        ExecutorService executor = Executors.newFixedThreadPool(1000);
        long startTime = System.currentTimeMillis();

        for (int i = 0; i < TOTAL_REQUESTS; i++) {
            final int requestId = i;
            executor.submit(() -> {
                // Sinxronizatsiya va resurslarni bloklash (Locking)
                synchronized (JavaHighLoadBaseline.class) {
                    processRequest(requestId);
                }
            });
        }

        executor.shutdown();
        executor.awaitTermination(10, TimeUnit.MINUTES);
        
        long endTime = System.currentTimeMillis();
        System.out.println("Java sarflagan vaqt: " + (endTime - startTime) + " ms");
    }

    private static void processRequest(int id) {
        // Ma'lumotlar bazasi yoki I/O operatsiyasi simulyatsiyasi
    }
}