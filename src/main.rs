use clap::{Parser, Subcommand, builder::Str};

mod drivers;
mod packages;
mod xbps;

#[derive(Parser)]
#[command(author, version, about, long_about = None)]
struct Cli {
    #[arg(short, long)]
    dir: Option<String>,

    #[arg(short, long)]
    base: Option<bool>,
}

fn main() {
    let cli = Cli::parse();
    let x = xbps::Xbps::new(cli.dir);

    let cpu = drivers::get_cpu();
    let gpu = drivers::get_gpu();

    let vc = vec!["asd".to_string()];

    xbps::install(&vc);
}
