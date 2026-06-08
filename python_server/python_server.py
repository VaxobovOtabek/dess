# Python - Asyncio Event Loop mexanizmi (Baseline)
import asyncio
import time

TOTAL_REQUESTS = 100000

async def process_request(request_id):
    # Non-blocking I/O operatsiyasi simulyatsiyasi
    await asyncio.sleep(0.001)

async def main():
    start_time = time.time()
    
    # 100,000 ta vazifani asinxron navbatga qo'shish
    tasks = [process_request(i) for i in range(TOTAL_REQUESTS)]
    await asyncio.gather(*tasks)
    
    end_time = time.time()
    print(f"Python Asyncio sarflagan vaqt: {(end_time - start_time) * 1000:.2f} ms")

if __name__ == "__main__":
    asyncio.run(main())