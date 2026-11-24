import os
import unittest
import yaml
import json

class TestGitHooksSecuritySuite(unittest.TestCase):
    def setUp(self):
        self.root = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))

    def test_core_files_exist(self):
        required = [
            "README.md",
            "Makefile",
            "SECURITY.md",
            ".gitattributes",
            ".pre-commit-config.yaml",
            ".secrets.baseline",
            ".yamllint.yml",
            ".tflint.hcl",
            "install-hooks.sh",
            "scripts/run-security-hooks.sh",
            "scripts/healthcheck.sh",
            "docs/architecture.svg"
        ]
        for f in required:
            p = os.path.join(self.root, f)
            self.assertTrue(os.path.exists(p), f"Required file '{f}' must exist")

    def test_pre_commit_config_hooks(self):
        cfg_path = os.path.join(self.root, ".pre-commit-config.yaml")
        with open(cfg_path, "r", encoding="utf-8") as f:
            cfg = yaml.safe_load(f)
        
        hook_ids = []
        for repo in cfg.get("repos", []):
            for h in repo.get("hooks", []):
                hook_ids.append(h["id"])
        
        # Verify required tools are present
        self.assertIn("gitleaks", hook_ids)
        self.assertIn("detect-secrets", hook_ids)
        self.assertIn("trivy-config", hook_ids)
        self.assertIn("tflint", hook_ids)
        self.assertIn("yamllint", hook_ids)
        self.assertIn("detect-private-key", hook_ids)
        self.assertIn("check-added-large-files", hook_ids)

    def test_baseline_json_validity(self):
        base_path = os.path.join(self.root, ".secrets.baseline")
        with open(base_path, "r", encoding="utf-8") as f:
            data = json.load(f)
        self.assertIn("version", data)
        self.assertIn("plugins_used", data)

    def test_gitattributes_content(self):
        path = os.path.join(self.root, ".gitattributes")
        with open(path, "r", encoding="utf-8") as f:
            content = f.read()
        self.assertIn("* text=auto eol=lf", content)
        self.assertIn("Makefile linguist-vendored=true", content)

if __name__ == "__main__":
    unittest.main()
