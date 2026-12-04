use crate::drivers;

pub fn get_base_packages() -> Vec<String> {
    vec![
        "base-container".to_string(),
        "linux-mainline".to_string(),
        "linux-firmware".to_string(),
        "ncurses".to_string(),
        "libgcc".to_string(),
        "file".to_string(),
        "less".to_string(),
        "dhcpcd".to_string(),
        "pciutils".to_string(),
        "usbutils".to_string(),
        "kbd".to_string(),
        "iproute2".to_string(),
        "iputils".to_string(),
        "opendoas".to_string(),
        "wifi-firmware".to_string(),
        "void-artwork".to_string(),
        "traceroute".to_string(),
        "ethtool".to_string(),
        "kmod".to_string(),
        "acpid".to_string(),
        "eudev".to_string(),
        "sof-firmware".to_string(),
    ]
}

pub fn get_all_packages() -> Vec<String> {
    vec![
        "void-repo-nonfree".to_string(),
        //"void-repo-multilib".to_string(),
        //"void-repo-multilib-nonfree".to_string(),
    ]
}

pub fn get_laniakea_packages() -> Vec<String> {
    vec![
        "yazi".to_string(),
        "foot".to_string(),
        "mangowc".to_string(),
        "lemurs".to_string(),
        "iwd".to_string(),
        "dbus".to_string(),
        "cronie".to_string(),
        "tlp".to_string(),
        "xdg-desktop-portal".to_string(),
        "alsa-utils".to_string(),
        "apulse".to_string(),
        "bluez".to_string(),
        "bluez-alsa".to_string(),
        "micro".to_string(),
    ]
}

pub fn get_cpu_packages(cpu: &drivers::CPU) -> Vec<String> {
    match cpu {
        drivers::CPU::Intel => vec!["intel-ucode".to_string()],
        drivers::CPU::Amd => vec!["linux-firmware-amd".to_string()],
    }
}

pub fn get_gpu_packages(gpu: &drivers::Gpu) -> Vec<String> {
    let mut packages = Vec::new();

    if gpu.intel || gpu.amd {
        packages.push("mesa-dri".to_string());
        packages.push("vulkan-loader".to_string());
    }

    if gpu.amd {
        packages.push("linux-firmware-amd".to_string());
        packages.push("mesa-vulkan-radeon".to_string());
        packages.push("mesa-vaapi".to_string());
    }

    if gpu.nvidia {
        packages.push("nvidia-firmware".to_string());
        packages.push("nvidia".to_string());
        packages.push("nvidia-dkms".to_string());
        //packages.push("nvidia-libs-32bit".to_string());
        packages.push("nvidia-vaapi-driver".to_string());
    }

    if gpu.intel {
        packages.push("linux-firmware-intel".to_string());
        packages.push("mesa-vulkan-intel".to_string());
        packages.push("intel-video-accel".to_string());
    }

    packages
}
