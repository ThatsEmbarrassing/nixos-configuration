import cv2
import numpy as np
from numpy.lib.stride_tricks import sliding_window_view

from common import colorize


def generate_mountains(wallpaper, ramp):
    gray = cv2.cvtColor(wallpaper, cv2.COLOR_BGR2GRAY)
    height, width = gray.shape

    clean = cv2.medianBlur(gray, 5)
    sobel_y = np.abs(cv2.Sobel(clean, cv2.CV_32F, 0, 1, ksize=3))
    sobel_y = cv2.GaussianBlur(sobel_y, (5, 3), 0)

    start_y = int(height * 0.50)
    ridge_y = np.full(width, height, dtype=np.float32)

    edges = sobel_y[start_y:] > 16
    valid = edges.any(axis=0)
    ridge_y[valid] = start_y + edges.argmax(axis=0)[valid]
    if np.any(valid):
        ridge_y = np.interp(
            np.arange(width),
            np.where(valid)[0],
            ridge_y[valid],
        ).astype(np.float32)
    else:
        # Fallback for images where the edge detector finds no ridge.
        ridge_y.fill(height * 0.68)

    padded = np.pad(ridge_y, 8, mode="edge")
    windows = sliding_window_view(padded, 17)
    ridge_y = np.median(windows, axis=1).astype(np.float32)
    ridge_y = cv2.GaussianBlur(
        ridge_y.reshape(1, -1),
        (7, 1),
        0,
    ).flatten()

    ridge_y += 2.5

    y_grid = np.arange(height, dtype=np.float32)[:, None]
    alpha = (np.clip((y_grid - ridge_y[None, :] + 1.0) / 2.0, 0.0, 1.0) * 255.0).astype(
        np.uint8
    )

    kernel = cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (7, 7))
    alpha = cv2.erode(alpha, kernel, iterations=1)
    alpha = cv2.GaussianBlur(alpha, (3, 3), 0)

    # Keep straight alpha. The compositor and GPU each apply it at blend time.
    return np.dstack([colorize(gray, ramp), alpha])
