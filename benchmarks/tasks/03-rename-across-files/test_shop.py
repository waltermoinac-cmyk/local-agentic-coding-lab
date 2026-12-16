import shop.pricing as pricing
from shop.cart import cart_total
from shop.invoice import invoice_lines
from shop.pricing import line_total


def test_line_total():
    assert line_total(10.0, 3, 0.1) == 27.0


def test_old_name_is_gone():
    assert not hasattr(pricing, "calc")


def test_callers_use_new_name():
    assert cart_total([(10.0, 3, 0.1), (5.0, 2, 0.0)]) == 37.0
    assert invoice_lines([(10.0, 3, 0.1)]) == ["3 x 10.00 = 27.00"]
