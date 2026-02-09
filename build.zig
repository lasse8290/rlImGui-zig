const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const raylib_dep = b.dependency("raylib_zig", .{
        .target = target,
        .optimize = optimize,
        .linkage = .dynamic,
    });
    const raylib_artifact = raylib_dep.artifact("raylib");

    const zgui_dep = b.dependency("zgui", .{
        .target = target,
        .optimize = optimize,
    });
    const imgui_artifact = zgui_dep.artifact("imgui");

    const rlimgui_dep = b.dependency("rlimgui", .{});

    const rlimgui_lib = b.addLibrary(.{
        .name = "rlimgui",
        .linkage = .static,
        .root_module = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .link_libcpp = true,
        }),
    });

    rlimgui_lib.addCSourceFile(.{
        .file = rlimgui_dep.path("rlImGui.cpp"),
        .flags = &.{ "-fno-exceptions", "-fno-rtti" },
    });
    rlimgui_lib.addCSourceFile(.{
        .file = b.path("src/imgui_ctx_wrapper.cpp"),
        .flags = &.{ "-fno-exceptions", "-fno-rtti" },
    });
    rlimgui_lib.addIncludePath(rlimgui_dep.path("."));
    rlimgui_lib.addIncludePath(zgui_dep.path("libs/imgui"));
    rlimgui_lib.addIncludePath(raylib_dep.path("lib"));
    rlimgui_lib.linkLibrary(imgui_artifact);
    rlimgui_lib.linkLibrary(raylib_artifact);
    b.installArtifact(rlimgui_lib);

    const rlimgui_module = b.addModule("rlimgui", .{
        .root_source_file = b.path("src/rlimgui.zig"),
        .target = target,
        .optimize = optimize,
    });
    rlimgui_module.addIncludePath(rlimgui_dep.path("."));
    rlimgui_module.addIncludePath(zgui_dep.path("libs/imgui"));
    rlimgui_module.addIncludePath(raylib_dep.path("lib"));

    _ = b.addModule("imgui_context", .{
        .root_source_file = b.path("src/imgui_context.zig"),
        .target = target,
        .optimize = optimize,
    });
}

pub fn addRlImGui(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    raylib_artifact: *std.Build.Step.Compile,
    imgui_artifact: *std.Build.Step.Compile,
) struct {
    module: *std.Build.Module,
    artifact: *std.Build.Step.Compile,
} {
    const rlimgui_lib = b.addLibrary(.{
        .name = "rlimgui",
        .linkage = .static,
        .root_module = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .link_libcpp = true,
        }),
    });

    rlimgui_lib.addCSourceFile(.{
        .file = b.path("rlImGui.cpp"),
        .flags = &.{ "-fno-exceptions", "-fno-rtti" },
    });
    rlimgui_lib.addCSourceFile(.{
        .file = b.path("src/imgui_ctx_wrapper.cpp"),
        .flags = &.{ "-fno-exceptions", "-fno-rtti" },
    });

    rlimgui_lib.linkLibrary(raylib_artifact);
    rlimgui_lib.linkLibrary(imgui_artifact);

    const rlimgui_module = b.addModule("rlimgui", .{
        .root_source_file = b.path("src/rlimgui.zig"),
        .target = target,
        .optimize = optimize,
    });

    return .{
        .module = rlimgui_module,
        .artifact = rlimgui_lib,
    };
}
