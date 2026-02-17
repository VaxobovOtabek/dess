import asyncio
import websockets
import psutil
import os

# --- SOZLAMALAR ---
PORT = 4000
connected_clients = set()

async def echo(websocket):
    # Mijoz ulandi
    connected_clients.add(websocket)
    try:
        async for message in websocket:
            # "Echo" - xabarni o'ziga qaytarish
            await websocket.send(message)
    except:
        pass
    finally:
        # Mijoz uzildi
        connected_clients.remove(websocket)

async def monitor_resources():
    process = psutil.Process(os.getpid())
    print(f"--- Python Server (Port {PORT}) Ishga tushdi ---")
    while True:
        await asyncio.sleep(5)
        # RAM sarfini MB da o'lchash
        mem_mb = process.memory_info().rss / 1024 / 1024
        print(f"[Python] Ulanishlar: {len(connected_clients)} | RAM: {mem_mb:.2f} MB")

async def main():
    async with websockets.serve(echo, "0.0.0.0", PORT):
        await monitor_resources()

if __name__ == "__main__":
    try:
        # Kutubxonalarni o'rnatish: pip install websockets psutil
        asyncio.run(main())
    except KeyboardInterrupt:
        print("Server to'xtatildi.")