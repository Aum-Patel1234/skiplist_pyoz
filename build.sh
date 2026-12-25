# source .venv/bin/activate
pyoz develop
# uv pip install --reinstall dist/skiplist_pyoz-0.1.0-cp314-cp314-manylinux_2_17_x86_64.whl
mv zig-out/lib/skiplist_pyoz.pyi .
python temp.py
