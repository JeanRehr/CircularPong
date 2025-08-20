#include "Window.h"

#include <stdio.h>

Window::Window(int width, int height, const char *title) {
    InitWindow(width, height, title);
    if (!IsWindowReady()) {
        fprintf(stderr, "Failed to initialize window.");
        is_open = false;
    }

    is_open = true;
}

Window::~Window() {
    if (is_open) {
        CloseWindow();
    }
}

void Window::update_size(int new_width, int new_height) {
    this->width = new_width;
    this->height = new_height;
}