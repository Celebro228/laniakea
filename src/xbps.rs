use std::env::consts::ARCH;
use std::process::Command;

pub struct Xbps {
    dir: Option<String>,
}

impl Xbps {
    pub fn new(dir: Option<String>) -> Self {
        Xbps { dir }
    }

    pub fn install(&self, packages: &[String]) {
        if let Some(dir) = &self.dir {
            install_for(&dir, packages);
        } else {
            install(packages);
        }
    }
}

fn install_for(r: &str, packages: &[String]) {
    let repo = "\"https://repo-default.voidlinux.org/current\"";
    let arch = format!("XBPS_ARCH={}", ARCH);
    let cmd = format!("{} xbps-install", arch);
    xbps_install(&cmd, &["-S", "-r", r, "-R", repo], packages);
}

fn install(packages: &[String]) {
    xbps_install("xbps-install", &["-S"], packages);
}

fn xbps_install(cmd: &str, args: &[&str], packages: &[String]) {
    Command::new(cmd)
        .args(args)
        .args(packages)
        .status()
        .expect("Failed to install package");
}
