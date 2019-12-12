## General Specification

**Computing:** 

2 Tegra X2 SoCs

2 Pascal GPUs

**CPU:** 

8 x ARM Cortex A57

4 x Denver

**GPU:** 

2 x Parker GPGPU

2 x 2 Streaming Multiprocessors (SM) Pascal

**Memory:**

6.3 GB

**Storage:**

43.2 GB

**Connectors**

An overview of the available connectors together with information on how to connect utilities can be found [here](https://docs.nvidia.com/drive/nvvib_docs/index.html#page/NVIDIA%2520DRIVE%2520Linux%2520SDK%2520Development%2520Guide%2Fboard_hardware_dpx2.html%23).

Other information regarding the Drive PX2 platform can be found [here](https://docs.nvidia.com/drive/nvvib_docs/index.html#page/NVIDIA%2520DRIVE%2520Linux%2520SDK%2520Development%2520Guide%2Fget_started_dpx.html%23).

# Tegra X2 (Parker series)
The board has two Tegra X2 (Parker) System on Chips (SoCs). Each SoC has a coherent multicore processor that has 2 NVIDIA Denver 2 ARM cores and 4 ARM Corte-A57 cores. The Denver 2 cores each have 128KB Instruction and 64KB Data level 1 cache and 2MB shared level 2 unified cache.

On each SoC is also a GPU implemented which is built on NVIDIA's Pascal architecture. The GPU has 256 CUDA cores and supports all the same features as discrete NVIDIA GPUs.

The SoCs also as other peripherals such as Audio Processing Engine (APE), Always-On Sensor Processing (AON/SPE), Video Decoder and Encoder, Boot and Power Management Processor (BPMP), Safty and Camera Engine (SCE) and more. A functional block diagram and more detailed information could be found in the [Technical Reference Manual](https://developer.nvidia.com/embedded/dlc/parker-series-trm) for the Parker series.

# Graphical Processing Units
