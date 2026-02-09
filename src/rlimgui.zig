const c = @cImport({
    @cInclude("rlImGui.h");
});

pub fn setup(darkTheme: bool) void {
    c.rlImGuiSetup(darkTheme);
}

pub fn shutdown() void {
    c.rlImGuiShutdown();
}

pub fn begin() void {
    c.rlImGuiBegin();
}

pub fn end() void {
    c.rlImGuiEnd();
}

pub fn beginInitImGui() void {
    c.rlImGuiBeginInitImGui();
}

pub fn endInitImGui() void {
    c.rlImGuiEndInitImGui();
}

pub fn beginDelta(delta_time: f32) void {
    c.rlImGuiBeginDelta(delta_time);
}

pub fn image(texture: *const c.Texture) void {
    c.rlImGuiImage(texture);
}

pub fn imageSize(texture: *const c.Texture, width: i32, height: i32) void {
    c.rlImGuiImageSize(texture, width, height);
}

pub fn imageSizeV(texture: *const c.Texture, size: c.Vector2) void {
    c.rlImGuiImageSizeV(texture, size);
}

pub fn imageRect(texture: *const c.Texture, dest_width: i32, dest_height: i32, source_rect: c.Rectangle) void {
    c.rlImGuiImageRect(texture, dest_width, dest_height, source_rect);
}

pub fn imageRenderTexture(render_texture: *const c.RenderTexture) void {
    c.rlImGuiImageRenderTexture(render_texture);
}

pub fn imageRenderTextureFit(render_texture: *const c.RenderTexture, center: bool) void {
    c.rlImGuiImageRenderTextureFit(render_texture, center);
}

pub fn imageButton(name: [*c]const u8, texture: *const c.Texture) bool {
    return c.rlImGuiImageButton(name, texture);
}

pub fn imageButtonSize(name: [*c]const u8, texture: *const c.Texture, size: c.Vector2) bool {
    return c.rlImGuiImageButtonSize(name, texture, size);
}
