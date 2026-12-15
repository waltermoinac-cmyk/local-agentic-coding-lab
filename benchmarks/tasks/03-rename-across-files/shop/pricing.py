def calc(price, qty, discount=0.0):
    """Total for a line item, discount as a fraction (0.1 = 10%)."""
    return round(price * qty * (1 - discount), 2)
