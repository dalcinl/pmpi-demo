#include <stdio.h>
#include "mpi.h"

void PMPI_Function(void) { printf("%s in %s\n", __FUNCTION__, __FILE__); }

#pragma weak MPI_Function
void MPI_Function(void) { printf("%s in %s\n", __FUNCTION__, __FILE__); PMPI_Function(); }
