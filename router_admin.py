import subprocess
import sys

WAN = "eth1"
LAN = "eth0"
LAN_NETWORK = "10.0.0.0/24"
LAN_ROUTER_IP = "10.0.0.100"

def run(*args):
	try:
		result = subprocess.run(
			args,
			capture_output=True,
			text=True,
			timeout=10,
			check=False,
		)
	except FileNotFoundError:
		return f"Cannot Find Command:{args[0]}"
	except subprocess.TimeoutExpired:
		return f"Timeout:{' '.join(args)}"

	if result.returncode != 0:
		return (
			f"ERROR ({result.returncode}): {' '.join(args)}\n"
			f"{result.stderr.strip()}"
		)

	return result.stdout.strip()

def check_forwarding():
	value = run("sysctl", "-n", "net.ipv4.ip_forward")
	print(f"IPv4 forwarding: {value}")
	return value == "1"

def check_interfaces():
	print("\n=== Interfaces ===")
	print(run("ip", "-br", "addr"))

	for interface in (WAN, LAN):
		state = run(
			"ip", "-o", "link", "show", "dev", interface
		)
		if state.startswith("ERROR") or "Cannot Find" in state:
			print(f"WARNING:Cannot Find {interface}")

def check_routes():
	print("\n=== IPv4 route ===")
	print(run("ip", "-4", "route", "show"))

	print("\n=== LAN route lookup ===")
	print(run("ip", "-4", "route", "get", "10.0.0.100"))

	print("\n=== WAN route lookup ===")
	print(run("ip", "-4", "route", "get", "20.0.0.100"))

def check_firewall():
	print("\n=== nftables rules ===")
	print(run("nft", "list", "ruleset"))

def main():
	print("Raspberry Pi Router Diagnostics")

	check_interfaces()
	check_routes()
	check_firewall()

	if not check_forwarding():
		print(
			"\nWARNING: IPv4 forwarding is disabled. "
			"Check /etc/sysctl.d/90-router.conf."
		)
		sys.exit(1)

	print("\nCommand Complete.")

if __name__ =="__main__":
	main()
