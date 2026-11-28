mod drivers;
mod xbps;

fn main() {
    println!("cpu: {:?}", drivers::get_cpu());
    println!("gpu: {:?}", drivers::get_gpu());
}
