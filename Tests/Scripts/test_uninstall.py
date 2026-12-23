from pathlib import Path
import subprocess
import unittest

class UninstallTests(unittest.TestCase):
    def test_manual_uninstall_instructions(self):
        path = Path(__file__).resolve().parents[2] / "scripts/uninstall.sh"
        result = subprocess.run(["/bin/bash", str(path)], capture_output=True, text=True, check=True)
        self.assertIn("/Applications/PathGlint.app", result.stdout)
        self.assertIn("Application Support/PathGlint", result.stdout)
        self.assertNotIn("com.oiloil.find", result.stdout)

if __name__ == "__main__":
    unittest.main()
