import java.util.concurrent.*;

public class JavaThroughputExperiment {
    public static void main(String[] args) throws InterruptedException {
        int totalRequests = 100000;
        // Serverdagi cheklangan oqimlar puli (Thread Pool)
        ExecutorService executor = Executors.newFixedThreadPool(200); 
        CountDownLatch latch = new CountDownLatch(totalRequests);
        
        long startTime = System.currentTimeMillis();
        
        for (int i = 0; i < totalRequests; i++) {
            executor.submit(() -> {
                try {
                    // Ma'lumotlar bazasiga yoki I/O ga murojaat qilish kutish vaqti
                    Thread.sleep(1); 
                } catch (InterruptedException e) {}
                latch.countDown();
            });
        }
        
        latch.await(); // Barcha so'rovlar tugashini kutish
        long endTime = System.currentTimeMillis();
        
        double seconds = (endTime - startTime) / 1000.0;
        System.out.println("Java O'tkazuvchanligi: " + (totalRequests / seconds) + " so'rov/sekund (RPS)");
        executor.shutdown();
    }
}