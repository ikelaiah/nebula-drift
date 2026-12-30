"""Find the brightest stars."""

from math import log10


def magnitude(flux, reference):
    if min(flux, reference) <= 0:
        raise ValueError("Invalid flux")
    return -2.5 * log10(flux / reference)


def visible(stars, limit=2.0):
    return [
        name
        for name, mag in stars.items()
        if mag <= limit
    ]


stars = {"Vega": 0.03, "Rigel": 0.13}
print(visible(stars))
