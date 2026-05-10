import subprocess
import time
import webbrowser
import os
import sys

def run_command(command, description):
    print(f"[*] {description}...")
    try:
        subprocess.run(command, check=True, shell=True)
    except subprocess.CalledProcessError as e:
        print(f"[!] Error during {description.lower()}: {e}")
        sys.exit(1)

def main():
    print("="*50)
    print("      NEXGEN CLOUD INVENTORY MANAGER - STARTER      ")
    print("="*50)

    # 1. Start Docker Compose
    run_command("docker compose up -d", "Starting Local Infrastructure (Backend + DB)")

    # 2. Wait for Health Check
    print("[*] Waiting for Backend API to be ready...", end="", flush=True)
    max_retries = 30
    ready = False
    for i in range(max_retries):
        try:
            # We use a simple curl-like check via python
            import urllib.request
            with urllib.request.urlopen("http://localhost:5000/api/health") as response:
                if response.getcode() == 200:
                    ready = True
                    break
        except:
            pass
        print(".", end="", flush=True)
        time.sleep(2)
    
    if not ready:
        print("\n[!] Timeout: Backend is taking too long to start. Check 'docker compose logs'.")
        sys.exit(1)
    
    print("\n[+] Backend is ONLINE!")

    # 3. Open Frontend
    frontend_path = os.path.abspath("frontend/index.html")
    print(f"[*] Launching Frontend: {frontend_path}")
    webbrowser.open(f"file://{frontend_path}")

    print("\n" + "="*50)
    print("   SUCCESS: NEXGEN IS RUNNING LOCALLY!   ")
    print("="*50)
    print("Commands:")
    print(" - View Logs: docker compose logs -f")
    print(" - Stop App:  docker compose down")
    print("="*50)

if __name__ == "__main__":
    main()
