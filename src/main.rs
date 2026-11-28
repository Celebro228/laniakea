use sysinfo::Gpus;
use sysinfo::{CpuRefreshKind, RefreshKind, System};

mod drivers;
mod xbps;

fn main() {
    let gpus = Gpus::new_with_refreshed_list().expect("GPU detection failed");

    for gpu in &gpus {
        println!("GPU: {:?}", gpu.model());
        println!("Vendor: {:?}", gpu.vendor());
        println!("Usage: {:?}", gpu.usage());
        println!("pci: {:?}", gpu.pci());

        if let Some(vram) = gpu.total_memory() {
            println!("VRAM: {} MB", vram / 1024 / 1024);
        }

        println!("----------------");
    }

    println!("CPU: {}", System::name().unwrap_or_default());
    println!("OS: {}", System::long_os_version().unwrap_or_default());

    let sys =
        System::new_with_specifics(RefreshKind::nothing().with_cpu(CpuRefreshKind::everything()))
            .unwrap();

    for cpu in sys.cpus() {
        println!("CPU: {:?}", cpu.brand());
        println!("Usage: {:?}", cpu.frequency());
        println!("{}", std::env::consts::ARCH);
        println!("----------------");
    }
}
