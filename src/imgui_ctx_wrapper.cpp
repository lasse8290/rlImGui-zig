#include "imgui.h"

extern "C" {
    void* imgui_get_current_context() {
        return ImGui::GetCurrentContext();
    }

    void imgui_set_current_context(void* ctx) {
        ImGui::SetCurrentContext((ImGuiContext*)ctx);
    }
}
