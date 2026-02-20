import socket

def send_inference_request(task_id, host='13.127.192.241', port=8080):
    # AF_INET = Internet/Networking
    client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    
    try:
        client.connect((host, port))
        message = f"INFERENCE_JOB_{task_id}"
        print(f"[ThinkPad] Sending: {message}")
        
        client.sendall(message.encode())
        
        response = client.recv(1024)
        print(f"[AWS Cloud] Received: {response.decode()}")
        
    except Exception as e:
        print(f"Connection failed: {e}")
    finally:
        client.close()

if __name__ == "__main__":
    print("Connecting to Sentinel Cloud...")
    for i in range(5):
        send_inference_request(i)