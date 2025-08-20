#ifndef WINDOW_H
#define WINDOW_H

#include "raylib.h"

struct Window {
    // Fields
    int width;
    int height;
    const char *title;
    bool is_open;

    // ctor and dtor
    Window(int w, int h, const char *title);
    ~Window();

    // Operator overload
    explicit operator bool() const { return is_open; }

    // Inline Methods
    void set_target_fps(int fps) { SetTargetFPS(fps); }
    bool should_close() { return WindowShouldClose(); }
    bool is_hidden() { return IsWindowHidden(); }
    bool is_focused() { return IsWindowFocused(); }
    bool is_resized() { return IsWindowResized(); }
    int get_width() { return GetScreenWidth(); }
    int get_height() { return GetScreenHeight(); }

    // Methods
    void update_size(int new_width, int new_height);
};

#endif //WINDOW_H