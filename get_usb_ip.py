"""
Auto-detect the USB tethering IP and start the Flask server on it.
Also generates a config file for the mobile app.
"""
import socket
import psutil

def get_usb_ip():
    """Find the USB tethering network interface IP"""
    interfaces = psutil.net_if_addrs()
    
    print("\n" + "="*60)
    print("  AVAILABLE NETWORK INTERFACES")
    print("="*60)
    
    for name, addrs in interfaces.items():
        for addr in addrs:
            if addr.family == socket.AF_INET:
                print(f"\n  Interface: {name}")
                print(f"  IP: {addr.address}")
                print(f"  Netmask: {addr.netmask}")
                
                # USB tethering usually uses 192.168.42.x or 192.168.137.x
                if '192.168.42' in addr.address or '192.168.137' in addr.address:
                    return addr.address
    
    # Fallback: return WiFi IP
    print("\n  ⚠️  No USB tethering detected. Using WiFi...")
    hostname = socket.gethostname()
    return socket.gethostbyname(hostname)

if __name__ == '__main__':
    ip = get_usb_ip()
    
    print("\n" + "="*60)
    print(f"  ✅ USE THIS IP IN YOUR MOBILE APP:")
    print(f"  📡 {ip}")
    print("="*60)
    
    print("\n  Update your hyperwatch.py to use this IP:")
    print(f"  API_URL = 'http://{ip}:5000/api/wearable/push'")
    print("\n" + "="*60)
