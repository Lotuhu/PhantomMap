# Kernel Analyzer

This is a static kernel analyzer forked from [KINT](https://github.com/CRYPTOlab/kint).

## Generate bitcode for Mali GPU driver
To generate the bitcode(bc) of Mali GPU driver, we instrumented the build system by integrating wllvm and adapting the toolchain through systematic configuration changes, including downgrading the sysroot, pruning incompatible flags, and modifying the android kernel defconfig to disable LLVM-unsupported features.

## Build the analyzer
Set the LLVM_BUILD in the Makefile.inc to your local LLVM BUILD directory before running make. We are using LLVM version 14.0.6 for compilation.

## How to run the analyzer
1. Before dumping the execution path from the syscall to certain functions, you need to give the names of these functions, which should be assigned to the global variable funcDumpPath in GlobalCtx.h.

2. Specify the struct name and field index by initializing the variable pageStructField in PageAnalyzer.h.

```bash
./build/lib/analyzer `find your_bitcode_folder -name "*.c.bc"` 
```
