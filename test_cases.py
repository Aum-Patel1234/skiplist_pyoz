import random
import skiplist_pyoz


def create_skiplist():
    return skiplist_pyoz.SkipList()


def test_empty():
    sl = create_skiplist()
    assert sl.search(10) is False


def test_insert_and_search():
    sl = create_skiplist()

    values = [78, 12, 78, 1, 77, 98]

    for value in values:
        sl.add(value)

    for value in values:
        assert sl.search(value) is True


def test_missing_values():
    sl = create_skiplist()

    for value in [10, 20, 30]:
        sl.add(value)

    for value in [-1, 0, 15, 25, 40]:
        assert sl.search(value) is False


def test_negative_and_zero():
    sl = create_skiplist()

    for value in [-100, -10, 0, 10, 100]:
        sl.add(value)

    for value in [-100, -10, 0, 10, 100]:
        assert sl.search(value) is True


def test_duplicates():
    sl = create_skiplist()

    for _ in range(5):
        sl.add(10)

    assert sl.search(10) is True

    for _ in range(5):
        sl.delete(10)

    assert sl.search(10) is False


def test_delete():
    sl = create_skiplist()

    for value in [10, 20, 30, 40, 50]:
        sl.add(value)

    sl.delete(30)

    assert sl.search(30) is False
    assert sl.search(10) is True
    assert sl.search(20) is True
    assert sl.search(40) is True
    assert sl.search(50) is True


def test_delete_nonexistent():
    sl = create_skiplist()

    sl.add(10)
    sl.delete(20)

    assert sl.search(10) is True
    assert sl.search(20) is False


def test_delete_empty():
    sl = create_skiplist()
    sl.delete(10)

    assert sl.search(10) is False


def test_reinsert_after_delete():
    sl = create_skiplist()

    sl.add(10)
    sl.delete(10)
    sl.add(10)

    assert sl.search(10) is True


def test_reverse_insertion():
    sl = create_skiplist()

    for value in range(1000, 0, -1):
        sl.add(value)

    for value in range(1, 1001):
        assert sl.search(value) is True


def test_large_insertion():
    sl = create_skiplist()

    for value in range(10000):
        sl.add(value)

    for value in range(10000):
        assert sl.search(value) is True


def test_randomized_operations():
    random.seed(42)

    sl = create_skiplist()
    reference = []

    for _ in range(5000):
        value = random.randint(-1000, 1000)

        if random.random() < 0.6:
            sl.add(value)
            reference.append(value)
        else:
            sl.delete(value)

            if value in reference:
                reference.remove(value)

        for check in random.sample(range(-1000, 1001), 10):
            assert sl.search(check) == (check in reference)


def test_repeated_construction():
    for _ in range(1000):
        sl = create_skiplist()

        for i in range(100):
            sl.add(i)

        for i in range(100):
            assert sl.search(i) is True
