#include <stdio.h>
#include "mpi.h"

void MPI_Function(void) { printf("%s in %s\n", __FUNCTION__, __FILE__); PMPI_Function(); }
