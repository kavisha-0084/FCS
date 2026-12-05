#include <stdio.h>  // For printf() and perror()
#include <stdlib.h> // For malloc(), free(), size_t, and NULL
#include <unistd.h> // For getpid()
#include <malloc.h> // For mallopt() and M_MMAP_THRESHOLD

int main() {
    // Explicitly set the mmap threshold to 128 KB (131072 bytes) for deterministic behavior
    mallopt(M_MMAP_THRESHOLD, 128 * 1024);
    printf("PID: %d\n\n", getpid());

    // 1. Small Allocation (< 128 KB)
    size_t small_size = 10 * 1024; // 10 KB
    printf("1. Requesting Small Allocation (%zu bytes)...\n", small_size);
    void *small_ptr = malloc(small_size);
    if (small_ptr == NULL) {
        perror("Small allocation failed");
        return 1;
    }
    printf("   Address: %p (Allocated via Heap/brk)\n\n", small_ptr);

    // 2. Large Allocation (>= 128 KB)
    size_t large_size = 500 * 1024; // 500 KB
    printf("2. Requesting Large Allocation (%zu bytes)...\n", large_size);
    void *large_ptr = malloc(large_size);
    if (large_ptr == NULL) {
        perror("Large allocation failed");
        free(small_ptr);
        return 1;
    }
    printf("   Address: %p (Allocated via mmap)\n\n", large_ptr);

    // 3. Freeing Memory
    printf("3. Freeing Small Allocation...\n");
    free(small_ptr); // Returned to malloc pool (brk unchanged)

    printf("4. Freeing Large Allocation...\n");
    free(large_ptr); // Returned immediately to OS via munmap()

    return 0;
}
