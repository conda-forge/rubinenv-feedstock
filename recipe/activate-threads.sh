# Syntax should be compatible with bash and zsh
# Keep this list in sync with set_thread_envvars().
export CONDA_RUBINENV_THREAD_VARS=""
for _var in OPENBLAS_NUM_THREADS GOTO_NUM_THREADS OMP_NUM_THREADS MKL_NUM_THREADS \
    MKL_DOMAIN_NUM_THREADS MPI_NUM_THREADS NUMEXPR_NUM_THREADS NUMEXPR_MAX_THREADS \
    NUMBA_NUM_THREADS ARROW_IO_THREADS VECLIB_MAXIMUM_THREADS RAYON_NUM_THREADS \
    POLARS_MAX_THREADS BLIS_NUM_THREADS; do
  if eval "[ -z \"\${${_var}+x}\" ]"; then
    eval "export ${_var}=1"
    CONDA_RUBINENV_THREAD_VARS="${CONDA_RUBINENV_THREAD_VARS} ${_var}"
  fi
done
if [ -z "${OMP_PROC_BIND+x}" ]; then
  export OMP_PROC_BIND=false
  CONDA_RUBINENV_THREAD_VARS="${CONDA_RUBINENV_THREAD_VARS} OMP_PROC_BIND"
fi
unset _var
