#include "Field.h"
#include "raylib.h"

Field::Field(Vector2 center, Vector2 line_start, Vector2 line_end, float radius, Color color):
    center(center),
    line_start(line_start),
    line_end(line_end),
    radius(radius),
    color(color) {}

void Field::draw() {
    DrawCircleLinesV(this->center, this->radius, this->color);
    DrawLineV(this->line_start, this->line_end, this->color);
}

//void Field::set_center(Vector2 center) {}
//void Field::set_center(int center_x, int center_y) {}