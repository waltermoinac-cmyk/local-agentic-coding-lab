def paginate(items, page, per_page):
    """Return the items on a 1-based page."""
    start = page * per_page
    end = start + per_page
    return items[start:end]


def page_count(total, per_page):
    """Number of pages needed to show total items."""
    return total // per_page
