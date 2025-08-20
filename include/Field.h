#ifndef FIELD_H
#define FIELD_H

#include "raylib.h"

class Field {
public:
    Vector2 center;
    Vector2 line_start;
    Vector2 line_end;
    float radius;
    Color color;

    ~Field() = default;

    void draw();
    void set_center(Vector2 center);
    void set_center(int center_x, int center_y);

private:
    Field(Vector2 center, Vector2 line_start, Vector2 line_end, float radius, Color color);
};

#endif // FIELD_H