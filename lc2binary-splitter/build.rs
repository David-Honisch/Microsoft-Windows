use std::io;
use winres::WindowsResource;

fn main() -> io::Result<()> {
    if cfg!(target_os = "windows") {
        let mut res = winres::WindowsResource::new();
        res.set_icon("favicon.ico")
           .set("InternalName", "LC2_CMD.EXE")
           // manually set version 1.0.0.0
           .set_version_info(winres::VersionInfo::PRODUCTVERSION, 0x0001000000000000);
        res.compile()?;
    }
    // WindowsResource::new()
    //     // This path can be absolute, or relative to your crate root.
    //     .set_toolkit_path("/usr/bin")
    //     .set_windres_path("x86_64-w64-mingw32-windres")
    //     .set_icon("./assets/icon.ico")
    //     .compile()?;
    Ok(())
}
