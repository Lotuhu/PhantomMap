# Mitigation Details

## Patch

### Pixel 6 (JM Architecture)

- **Location**: `patch/pixel6_jm/`
- **Files**:
  - `kbase.patch`
  - `pixel.patch`
- **images**: `patch/images/pixel6_imgs/`
- **Target**: Mali JM version GPU driver
- **Purpose**: PhantomMap mitigations for Mali JM

### Pixel 7 (CSF Architecture)

- **Location**: `patch/pixel7_csf/pixel7_imgs/`
- **Files**:
  - `kbase.patch`
  - `pixel.patch`
- **images**: `patch/images/`
- **Target**: Mali CSF version GPU driver
- **Purpose**: PhantomMap mitigations for Mali CSF

## Performance Testing

The `performance_test/` directory contains aarch64 adaptation code used for performance comparison testing.

To run the benchmarks, download the required resources and place them in the corresponding subfolders:

- **Android NDK 27**:  
  Download from the [official page](https://developer.android.com/ndk/downloads) and place it in `./android_ndk/`.

- **Rodinia datasets**:  
  Available from the [GPU-Rodinia mirror](https://github.com/yuhc/gpu-rodinia).  
  Place the following files in `./performance_test/gpu-rodinia/data/`:
  - `leukocyte/testfile.avi`
  - `mummergpu/NC_003997_q100bp.fna`

## LTP Testing

The `ltp_test/` directory contains android ltp test results comparing:

- **LTP test results before patches**
- **LTP test results after patches**
