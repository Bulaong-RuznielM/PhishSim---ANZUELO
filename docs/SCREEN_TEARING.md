# Screen tearing notes

The game now has an explicit project VSync setting and a small display manager:

- `display/window/vsync/vsync_mode=1`
- `DisplayManager` applies VSync and the frame limit on startup.
- Settings → Display exposes VSync and frame limit.

The Godot editor is a separate application. Its own VSync setting is already enabled (`interface/editor/display/vsync_mode = 1`), so editor tearing is usually one of these:

1. **Editor idle frame rate is too high**
   - The local editor setting has been set to `interface/editor/timers/low_processor_mode_sleep_usec = 16666`.
   - This caps the editor near 60 updates per second instead of roughly 145.
   - Restart the editor once for it to take effect.

2. **Vulkan / driver issue**
   - Launch the editor once with the OpenGL3 renderer:
     `Godot_v4.7.2-stable_win64_console.exe --editor --rendering-driver opengl3`
   - If tearing disappears, keep that renderer or update the GPU driver.

3. **Multi-window compositor issue**
   - Try `interface/editor/display/single_window_mode = true`.
   - Or disable `interface/multi_window/enable` temporarily.

4. **Laptop GPU selection**
   - Force the Godot console executable to the high-performance AMD GPU in Windows Graphics settings.
   - This machine reports an AMD Radeon R7 M460, which may be a switchable-graphics laptop GPU.

5. **Driver-level sync**
   - Disable AMD Enhanced Sync for testing.
   - Test with FreeSync off.
   - Set game VSync to “On” in the AMD control panel.

## Game testing

Test all three:

- windowed
- borderless fullscreen
- exclusive fullscreen

Also test with:

- VSync on + frame limit 60
- VSync on + frame limit 120
- VSync off + frame limit 60

Use the high-contrast test scene:

```powershell
& $env:GODOT_EXE --path . --scene res://tests/tear_test.tscn
```

A screenshot cannot show tearing; inspect the moving bar visually.

If the game is clean but the editor still tears, the remaining issue is editor/driver/compositor-level, not the project.
