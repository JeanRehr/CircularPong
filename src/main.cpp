#include <stdio.h>
#include <raylib.h>

#include "Window.h"
#include "Field.h"

int width = 800;
int height = 800;

int main(void) {
    // Initialization
    //--------------------------------------------------------------------------------------

    // Configure and create application window
    SetConfigFlags(FLAG_WINDOW_RESIZABLE);
    Window window(width, height, "test");

    if (!window) {
        fprintf(stderr, "Error opening graphics window.\n");
        return -1;
    }

    //window.set_target_fps(60);

    Field field1(window.get_width() / 2, window.get_height() / 2, 100, BLACK);

    // Main application loop
    while (!window.should_close()) {
        // Update
        //----------------------------------------------------------------------------------

        // Handle window resize events
        if (window.is_resized()) {
            window.update_size(window.get_width(), window.get_height());
        }

        //----------------------------------------------------------------------------------

        // Draw
        //----------------------------------------------------------------------------------
        BeginDrawing();
        ClearBackground(RAYWHITE);
        //DrawCircleLines(window.get_width() / 2, window.get_height() / 2, 100, BLACK);
        field1.draw();
        EndDrawing();
        //----------------------------------------------------------------------------------
    }

    // De-initialization
    //--------------------------------------------------------------------------------------
    //--------------------------------------------------------------------------------------
    return 0;
}

/* #include <stdio.h>
#include <raylib.h>

int width = 800;
int height = 800;

int main(void) {
    // Initialization
    //--------------------------------------------------------------------------------------

    // Configure and create application window
    SetConfigFlags(FLAG_WINDOW_RESIZABLE);
    InitWindow(width, height, "test");

    if (!IsWindowReady()) {
        fprintf(stderr, "Error opening graphics window.\n");
        return -1;
    }

    //SetTargetFPS(60);

    // Main application loop
    while (!WindowShouldClose()) {
        // Update
        //----------------------------------------------------------------------------------

        // Handle window resize events
        if (IsWindowResized()) {
            width = GetScreenWidth();
            height = GetScreenHeight();
        }

        //----------------------------------------------------------------------------------

        // Draw
        //----------------------------------------------------------------------------------
        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawText(TextFormat("window width %d, window height %d", GetScreenWidth(), GetScreenHeight()), GetScreenWidth() / 2, GetScreenHeight() / 2, 30, BLACK);
        DrawFPS(GetScreenWidth() - 50, GetScreenHeight() - 50);
        EndDrawing();
        //----------------------------------------------------------------------------------
    }

    // De-initialization
    //--------------------------------------------------------------------------------------
    //--------------------------------------------------------------------------------------

    printf("END.\n");
    return 0;
} */

