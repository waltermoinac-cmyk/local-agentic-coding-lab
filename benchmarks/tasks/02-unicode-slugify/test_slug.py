from slug import slugify


def test_basic():
    assert slugify("Hello World") == "hello-world"


def test_accents_are_removed():
    assert slugify("Operación Térmica Año 2026") == "operacion-termica-ano-2026"


def test_punctuation_and_repeated_separators():
    assert slugify("  Hello,   World!  ") == "hello-world"
    assert slugify("a -- b") == "a-b"


def test_empty():
    assert slugify("") == ""
