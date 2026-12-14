# Syntax should be compatible with bash and zsh
if [ -n "${CONDA_RUBINENV_THREAD_VARS}" ]; then
  eval "unset ${CONDA_RUBINENV_THREAD_VARS}"
fi
unset CONDA_RUBINENV_THREAD_VARS
