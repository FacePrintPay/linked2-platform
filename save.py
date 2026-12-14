import subprocess, sys
txt = subprocess.check_output(["termux-clipboard-get"]).decode("utf-8")
open(sys.argv[1], "w", encoding="utf-8").write(txt)
print("SAVED:", len(txt), "bytes")
