/* Practical 6: Basic dynamic memory allocation with malloc().
 * Compile: gcc -Wall Practical_6.c -o Practical_6
 * Run: ./Practical_6
 * The accompanying TXT file contains the full practical procedures for free,
 * vmstat, sbrk, mmap and process memory inspection.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(void) {
    const size_t size = 1024 * 1024; /* 1 MiB */
    char *buffer = malloc(size);

    if (buffer == NULL) {
        perror("malloc");
        return EXIT_FAILURE;
    }

    memset(buffer, 'A', size);
    printf("Allocated and initialized %zu bytes of memory.\n", size);
    free(buffer);
    puts("Memory released.");
    return EXIT_SUCCESS;
}
