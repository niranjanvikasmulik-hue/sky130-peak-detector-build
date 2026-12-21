"""Create a labelled SVG plot from ngspice wrdata output."""
from pathlib import Path


def plot_waveforms(data_file, svg_file, step_ns):
    rows = []
    with Path(data_file).open(encoding="utf-8") as stream:
        next(stream)
        for line in stream:
            fields = line.split()
            if len(fields) >= 4:
                rows.append(tuple(float(x) for x in fields[:4]))
    if not rows:
        raise ValueError("No waveform samples")
    # Keep extrema in each time bucket, including narrow reset edges.
    buckets = {}
    for i, row in enumerate(rows):
        key = int(row[0] / 355e-6 * 600)
        buckets.setdefault(key, []).append(i)
    selected = set()
    for indices in buckets.values():
        selected.update((indices[0], indices[-1]))
        for col in (1, 2, 3):
            selected.add(min(indices, key=lambda i: rows[i][col]))
            selected.add(max(indices, key=lambda i: rows[i][col]))
    samples = [rows[i] for i in sorted(selected)]
    left, top, width, height = 85, 90, 930, 340
    def x(t):
        return left + width * t / 355e-6
    def y(v):
        return top + height * (1 - v / 2.0)
    parts = [
        '<svg xmlns="http://www.w3.org/2000/svg" width="1080" height="515" viewBox="0 0 1080 515">',
        '<rect width="1080" height="515" fill="#fff"/>',
        '<g font-family="Arial,sans-serif" fill="#193247">',
        '<text x="85" y="34" font-size="23" font-weight="bold">Sky130A peak hold</text>',
        f'<text x="85" y="58" font-size="14">TT · 3.3 V · 25 °C · {step_ns} ns maximum step</text>',
    ]
    for v in (0, 0.5, 1, 1.5, 2):
        yy = y(v)
        parts.append(f'<path d="M{left} {yy:.2f}h{width}" stroke="#dce5ea"/>')
        parts.append(f'<text x="70" y="{yy+5:.2f}" text-anchor="end" font-size="13">{v:g}</text>')
    for t in range(0, 351, 50):
        xx = x(t * 1e-6)
        parts.append(f'<path d="M{xx:.2f} {top}v{height}" stroke="#dce5ea"/>')
        parts.append(f'<text x="{xx:.2f}" y="451" text-anchor="middle" font-size="13">{t}</text>')
    parts.extend([
        '<path d="M85 90v340h930" fill="none" stroke="#193247"/>',
        '<text x="30" y="84" font-size="14">V</text>',
        '<text x="550" y="481" font-size="15" text-anchor="middle">Time (µs)</text>',
    ])
    for col, color, label, lx in ((1, "#2266bb", "VIN", 700),
                                  (2, "#00866b", "VHOLD", 795),
                                  (3, "#c84735", "RESET", 910)):
        points = " ".join(f"{x(r[0]):.2f},{y(r[col]):.2f}" for r in samples)
        parts.append(f'<polyline points="{points}" fill="none" stroke="{color}" stroke-width="2"/>')
        parts.append(f'<text x="{lx}" y="58" font-size="14" fill="{color}">{label}</text>')
    parts.append('</g></svg>')
    Path(svg_file).write_text("\n".join(parts), encoding="utf-8")
