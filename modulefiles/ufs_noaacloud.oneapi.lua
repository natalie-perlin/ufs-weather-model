help([[
loads UFS Model prerequisites for NOAA Parallelworks/Intel
]])

-- Workaround for IFUNC symbol resolution conflicts between system libraries and Intel oneAPI runtime.
prepend_path("LD_PRELOAD", "/lib64/libz.so.1:/lib64/libm.so.6")

prepend_path("MODULEPATH", "/pw/apps/modules/intel/2025.3.0/")
prepend_path("MODULEPATH", "/contrib/spack-stack-rocky9/spack-stack-2.1.1/envs/ue-oneapi-2025.3.0/modules/Core")
prepend_path("MODULEPATH", "/contrib/spack-stack-rocky9/spack-stack-2.1.1/envs/ue-oneapi-2025.3.0/modules/intel-oneapi-mpi/2021.17/gcc/12.4.0")
prepend_path("MODULEPATH", "/apps/modules/modulefiles")

stack_oneapi_ver=os.getenv("stack_oneapi_ver") or "2025.3.0"
load(pathJoin("stack-intel-oneapi-compilers", stack_oneapi_ver))

stack_impi_ver=os.getenv("stack_impi_ver") or "2021.17"
load(pathJoin("stack-intel-oneapi-mpi", stack_impi_ver))

cmake_ver=os.getenv("cmake_ver") or "3.31.8"
load(pathJoin("cmake", cmake_ver))

load("ufs_common")

nccmp_ver=os.getenv("nccmp_ver") or "1.9.0.1"
load(pathJoin("nccmp", nccmp_ver))

setenv("CC", "mpiicx")
setenv("CXX", "mpiicpx")
setenv("FC", "mpiifx")
setenv("I_MPI_CC","icx")
setenv("I_MPI_CXX","icpx")
setenv("I_MPI_FC","ifx")

setenv("CMAKE_Platform", "noaacloud.oneapi")

whatis("Description: UFS build environment")
