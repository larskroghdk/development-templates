import string
import subprocess
import sys
import tempfile
from pathlib import Path

import yaml

TEMPLATE = Path(__file__).resolve().parents[1] / "user-data.pkrtpl.yaml"
USERNAME = "builder"
SSH_PUBLIC_KEY = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIExampleTestKey builder@example.invalid"


def main() -> int:
    template = string.Template(TEMPLATE.read_text(encoding="utf-8"))
    rendered = template.substitute(username=USERNAME, ssh_public_key=SSH_PUBLIC_KEY)
    with tempfile.TemporaryDirectory() as work_dir:
        user_data = Path(work_dir) / "user-data"
        user_data.write_text(rendered, encoding="utf-8")
        subprocess.run(["cloud-init", "schema", "--config-file", str(user_data)], check=True)
    autoinstall = yaml.safe_load(rendered)["autoinstall"]
    user = autoinstall["user-data"]["users"][0]
    checks = {
        "the build user gets the username": user["name"] == USERNAME,
        "the build user gets the SSH key": user["ssh_authorized_keys"] == [SSH_PUBLIC_KEY],
        "the build user's password is locked": user["lock_passwd"] is True,
        "SSH password authentication is off": autoinstall["ssh"]["allow-pw"] is False,
    }
    for description, passed in checks.items():
        print(f"{'ok  ' if passed else 'FAIL'} {description}")
    return 0 if all(checks.values()) else 1


if __name__ == "__main__":
    sys.exit(main())
