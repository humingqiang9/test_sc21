import psutil
import random
import string

def generate_random_filename():
    """Generate a random filename with .txt extension"""
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"processes_{random_part}.txt"

def get_processes_and_save():
    """Get list of processes and save to a file with random name"""
    # Get the list of processes
    processes = []
    for proc in psutil.process_iter(['pid', 'name', 'username', 'status']):
        try:
            processes.append(proc.info)
        except (psutil.NoSuchProcess, psutil.AccessDenied):
            # Handle cases where process disappears or access is denied
            pass
    
    # Generate a random filename
    filename = generate_random_filename()
    
    # Save the processes to the file
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Process List:\n")
        f.write("-" * 50 + "\n")
        for proc in processes:
            f.write(f"PID: {proc['pid']}, Name: {proc['name']}, User: {proc.get('username', 'N/A')}, Status: {proc['status']}\n")
    
    print(f"Process list saved to: {filename}")

if __name__ == "__main__":
    get_processes_and_save()