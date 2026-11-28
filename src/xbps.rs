use std::env::consts::ARCH;
use std::process::Command;

pub fn install_for(r: &str, packages: &[&str]) {
    let repo = "\"https://repo-default.voidlinux.org/current\"";
    let arch = format!("XBPS_ARCH={}", ARCH);
    let cmd = format!("{} xbps-install", arch);
    xbps_install(&cmd, &["-S", "-r", r, "-R", repo], packages);
}

pub fn install(packages: &[&str]) {
    xbps_install("xbps-install", &["-S"], packages);
}

fn xbps_install(cmd: &str, args: &[&str], packages: &[&str]) {
    Command::new(cmd)
        .args(args)
        .args(packages)
        .status()
        .expect("Failed to install package");
}
