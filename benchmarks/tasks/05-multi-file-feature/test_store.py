import pytest

from inventory.errors import InventoryError, OutOfStock, UnknownSku
from inventory.store import Store


def make():
    s = Store()
    s.add("A", 5)
    return s


def test_remove_reduces_stock():
    s = make()
    s.remove("A", 2)
    assert s.quantity("A") == 3


def test_remove_all_deletes_sku():
    s = make()
    s.remove("A", 5)
    assert s.quantity("A") == 0
    assert "A" not in s.skus()


def test_unknown_sku():
    with pytest.raises(UnknownSku):
        make().remove("B", 1)


def test_out_of_stock_leaves_stock_unchanged():
    s = make()
    with pytest.raises(OutOfStock) as e:
        s.remove("A", 6)
    assert s.quantity("A") == 5
    assert "A" in str(e.value)


def test_errors_share_base_class():
    assert issubclass(UnknownSku, InventoryError)
    assert issubclass(OutOfStock, InventoryError)


def test_remove_rejects_non_positive():
    with pytest.raises(ValueError):
        make().remove("A", 0)
