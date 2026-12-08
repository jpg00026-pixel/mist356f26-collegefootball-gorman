"""Uvicorn entry point for the API defined in main.apis.py."""
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path

spec = spec_from_file_location("college_football_api", Path(__file__).with_name("main.apis.py"))
module = module_from_spec(spec)
spec.loader.exec_module(module)
app = module.app
