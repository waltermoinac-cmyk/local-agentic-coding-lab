from shop.pricing import calc


def cart_total(lines):
    """lines: list of (price, qty, discount)."""
    return round(sum(calc(p, q, d) for p, q, d in lines), 2)
