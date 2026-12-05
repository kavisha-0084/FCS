#include <stdio.h>  // For printf(), getchar(), and perror()
#include <stdlib.h> // For malloc(), free(), and size_t
#include <string.h> // For memset()
#include <unistd.h> // For getpid()

int main() {
    printf("Process PID: %d\n", getpid());
    printf("Press ENTER to allocate virtual memory...");
    getchar();

    size_t size = 100 * 1024 * 1024; // 100 MB
    char *buffer = (char *)malloc(size);
    if (buffer == NULL) {
        perror("Memory allocation failed");
        return 1;
    }

    printf("[MALLOC COMPLETE] Allocated 100MB Virtual Memory.\n");
    printf("Press ENTER to touch physical memory (trigger page faults)...");
    getchar();

    // Write data to trigger physical page allocation (Demand Paging)
    memset(buffer, 'A', size);

    printf("[TOUCH COMPLETE] Written to 100MB Physical Memory.\n");
    printf("Press ENTER to exit...");
    getchar();

    free(buffer);
    return 0;
}
