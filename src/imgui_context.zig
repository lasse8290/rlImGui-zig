pub const Context = *anyopaque;

extern "c" fn imgui_get_current_context() ?Context;
extern "c" fn imgui_set_current_context(ctx: ?Context) void;

pub fn getCurrentContext() ?Context {
    return imgui_get_current_context();
}

pub fn setCurrentContext(ctx: ?Context) void {
    imgui_set_current_context(ctx);
}
