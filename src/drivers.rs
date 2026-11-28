use sysinfo::Gpus;
use sysinfo::{CpuRefreshKind, RefreshKind, System};

#[derive(Debug)]
pub struct Gpu {
    pub amd: bool,
    pub intel: bool,
    pub nvidia: bool,
}

#[derive(Debug)]
pub enum CPU {
    Amd,
    Intel,
}

pub fn get_gpu() -> Gpu {
    let gpus = Gpus::new_with_refreshed_list().expect("GPU detection failed");
    let mut gpu = Gpu {
        amd: false,
        intel: false,
        nvidia: false,
    };

    for g in &gpus {
        let text = format!(
            "{} {}",
            g.model().unwrap_or_default(),
            g.vendor().unwrap_or_default(),
        )
        .to_lowercase();

        if text.contains("amd") || text.contains("ati") || text.contains("radeon") {
            gpu.amd = true;
        }
        if text.contains("intel") {
            gpu.intel = true;
        }
        if text.contains("nvidia") {
            gpu.nvidia = true;
        }
    }

    gpu
}

pub fn get_cpu() -> CPU {
    let sys =
        System::new_with_specifics(RefreshKind::nothing().with_cpu(CpuRefreshKind::everything()))
            .unwrap();

    for cpu in sys.cpus() {
        let text = cpu.brand().to_lowercase();
        if text.contains("amd") || text.contains("ati") || text.contains("radeon") {
            return CPU::Amd;
        }
        if text.contains("intel") {
            return CPU::Intel;
        }
    }

    panic!("CPU not detected");
}
