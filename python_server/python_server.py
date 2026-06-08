import asyncio
import time

async def handle_request():
    # Asinxron I/O kutish jarayoni (masalan, API ga so'rov)
    await asyncio.sleep(0.001)

async def run_experiment():
    total_requests = 100000
    start_time = time.time()
    
    # 100,000 ta so'rovni bitta event loop navbatiga tiqish
    tasks = [handle_request() for _ in range(total_requests)]
    await asyncio.gather(*tasks)
    
    end_time = time.time()
    seconds = end_time - start_time
    
    throughput = total_requests / seconds
    print(f"Python O'tkazuvchanligi: {throughput:.2f} so'rov/sekund (RPS)")

if __name__ == "__main__":
    asyncio.run(run_experiment())