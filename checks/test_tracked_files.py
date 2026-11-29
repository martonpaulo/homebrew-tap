import subprocess
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def git(*args: str) -> subprocess.CompletedProcess:
    return subprocess.run(["git", "-C", str(ROOT), *args], capture_output=True, text=True)


class TrackedFiles(unittest.TestCase):
    def test_no_python_bytecode_is_tracked(self):
        result = git("ls-files", "*.pyc")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(result.stdout, "")

    def test_python_bytecode_is_ignored(self):
        result = git("check-ignore", "-q", "checks/__pycache__/example.pyc")
        self.assertEqual(result.returncode, 0, "checks/__pycache__/ is not ignored")


if __name__ == "__main__":
    unittest.main()
