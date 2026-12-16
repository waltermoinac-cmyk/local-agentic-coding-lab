from shop.pricing import calc


def invoice_lines(lines):
    return [f"{q} x {p:.2f} = {calc(p, q, d):.2f}" for p, q, d in lines]
