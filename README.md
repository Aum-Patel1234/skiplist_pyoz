# A Skip List implementation using [PyOZ](https://github.com/pyozig/PyOZ) (Zig + Python).

## Video
[Watch the implementation](https://youtu.be/rKb-901FuXo)

---

# skiplist_pyoz

A Python extension module built with [PyOZ](https://github.com/pyozig/PyOZ).

## Building

```bash
# Using PyOZ CLI (recommended)
pyoz build

# Or using Zig directly
zig build
```

## Development

```bash
# Install in development mode
pyoz develop

# Now you can import and test
python -c "import skiplist_pyoz; print(skiplist_pyoz.add(2, 3))"
```

## Building Wheels

```bash
# Build a wheel for distribution
pyoz build

# The wheel will be in dist/
```

## Usage

```python
import skiplist_pyoz

# Add two numbers
result = skiplist_pyoz.add(2, 3)
print(result)  # 5

# Multiply floats
result = skiplist_pyoz.multiply(2.5, 4.0)
print(result)  # 10.0

# Get a greeting
print(skiplist_pyoz.greet("World"))
```
