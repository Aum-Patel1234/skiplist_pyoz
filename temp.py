import skiplist_pyoz

print(skiplist_pyoz.add(2, 3))

p1 = skiplist_pyoz.Point(1, 2)
p2 = skiplist_pyoz.Point(2, 3)
# point.x = 1
# point.y = 2
# print(skiplist_pyoz.Point.origin())

print(p1 + p2)
print(skiplist_pyoz.greet("aum"))
sl = skiplist_pyoz.SkipList()
sl.add(78)
sl.add(75)
sl.add(78)
sl.add(1)
sl.add(77)
sl.add(78)
sl.add(-78)
sl.traverse()
print(sl.search(44))
print(sl.search(78))
print(sl.search(-78))
print(sl.search(-73))
print(sl.search(1))
sl.delete(1)
print(sl.search(1))
sl.traverse()

#
# print(dir(skiplist_pyoz))
# print(p1.magnitude())
# print(p1.origin())
# print(dir(p1))
