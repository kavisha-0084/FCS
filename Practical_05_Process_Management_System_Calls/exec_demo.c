#include <stdio.h>     // For printf() and perror()
#include <stdlib.h>    // For exit() and EXIT_FAILURE
#include <unistd.h>    // For fork() and execlp()
#include <sys/types.h> // For pid_t

int main() {
    pid_t pid = fork();

    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[CHILD] Replacing process image with 'ls -l'...\n");
        // execlp replaces child code. Arguments: (file, arg0, arg1, ..., NULL)
        execlp("ls", "ls", "-l", NULL);
        // Reached ONLY if execlp fails
        perror("execlp failed");
        exit(EXIT_FAILURE);
    } else {
        printf("[PARENT] Child spawned. Parent continuing execution...\n");
    }

    return 0;
}
