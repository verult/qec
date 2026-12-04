# qec

Belief-propagation (BP) decoders for quantum error correction, written in Rust,
with real-time FPGA decoders in SystemVerilog. Covers 2D color codes and
bivariate bicycle (qLDPC) codes, from classical min-sum BP through Relay-BP and
ensemble decoders.

This is a learning project. The plan, readings and exercises live in the
[Linear project](https://linear.app/verult/project/learn-bp-based-qec-decoding-7a54d26db8f3).

## Layout

- `.devcontainer/`: Podman dev container with the Rust, Verilator and Stim toolchain
- Cargo workspace (`qec-core`, `decoders`, `bench`) and `rtl/`: added in Stage 0

## Getting started

Open the folder in VS Code with the Dev Containers extension, using Podman
(set `dev.containers.dockerPath` to `podman` in your user settings), then
choose **Reopen in Container**.

## License

MIT. See [LICENSE](LICENSE).
