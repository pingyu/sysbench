########################################################################
Tests for the --rate option (aka the limited rate mode)
########################################################################

# Failing to deliver the requested rate should remain fatal by default
  $ sysbench --time=1 --threads=1 --rate=2000000000 cpu run --verbosity=1
  FATAL: The event queue is full. This means the worker threads are unable to keep up with the specified event generation rate
  [1]

# Failing to deliver the requested rate should warn and continue when --rate-best-effort=on
  $ sysbench --time=1 --threads=1 --rate=2000000000 --rate-best-effort=on cpu run --verbosity=2
  WARNING: The event queue is full. This means the worker threads are unable to keep up with the specified event generation rate. Continuing in best-effort mode because --rate-best-effort=on
