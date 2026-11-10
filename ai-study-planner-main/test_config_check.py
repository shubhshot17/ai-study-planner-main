  import os

os.environ.pop("SECRET_KEY", None)
import importlib.util

spec = importlib.util.spec_from_file_location(
    "config", r"d:\ai-study-planner-main\ai-study-planner-main\backend\config.py"
)
cfg = importlib.util.module_from_spec(spec)
spec.loader.exec_module(cfg)

# With SECRET_KEY unset, ProductionConfig must raise
try:
    cfg.ProductionConfig()
except RuntimeError as e:
    print("OK raised:", e)
else:
    print("FAIL: no error raised")

# With SECRET_KEY set, it must succeed
os.environ["SECRET_KEY"] = "test-secret"
print("OK constructed:", cfg.ProductionConfig().SECRET_KEY)
