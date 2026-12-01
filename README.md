# Rust Bloom: Projects

This is where Rust Bloom members share the projects they build each week. Every project here was written by a member and submitted through a pull request.

New here? Rust Bloom is a community for women learning Rust. Our weekly guides are at [Rust-Bloom/rust-foundation-weekly-guides](https://github.com/Rust-Bloom/rust-foundation-weekly-guides).

## How it's organised

Each member has one folder, named exactly like her GitHub username. Inside it, each week's project has its own folder.

```
your-username/
  week-02-temperature/
    Cargo.toml
    src/
      main.rs
```

## How to add your project

Each weekly guide tells you which project to build and walks you through submitting it. In short:

1. Fork this repository.
2. In your fork, click **Add file**, then **Create new file**, and create your folder by typing it into the file name, with a `/` after each folder: `your-username/week-02-temperature/Cargo.toml`. GitHub doesn't allow empty folders, so your folders appear as soon as you save that first file.
3. Add the rest of your project the same way, for example `src/main.rs` inside your project folder.
4. Open a pull request to this repository.

## Rules

- Only add or change files inside your own folder: `your-username/`
- Don't include the `target` folder, editor settings, or anything personal to your computer. Your project only needs `Cargo.toml` and the `src` folder.
- One project per week is plenty.

## Automatic checks

When you open a pull request, GitHub checks that:

1. Your files are all inside your own folder.
2. There's no `target` folder or other files that don't belong.
3. Your project builds with `cargo build`.

A green tick means everything passed. A red cross means something needs fixing: click **Details** next to the check to see what. Fix it in your fork and commit again, and the checks run again by themselves.

Stuck? Ask in **#ask-anything** on our Discord.
