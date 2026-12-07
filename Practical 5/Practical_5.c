/* Practical 5: Process creation using fork().
 * Demonstrates parent/child process IDs. Compile: gcc -Wall Practical_5.c -o Practical_5
 * Run: ./Practical_5
 */
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main(void) {
    pid_t pid = fork();

    if (pid < 0) {
        perror("fork failed");
        return EXIT_FAILURE;
    } else if (pid == 0) {
        printf("[CHILD] PID: %d | PPID: %d\n", getpid(), getppid());
        _exit(EXIT_SUCCESS);
    } else {
        int status = 0;
        printf("[PARENT] PID: %d | Child PID: %d\n", getpid(), pid);
        if (waitpid(pid, &status, 0) < 0) {
            perror("waitpid failed");
            return EXIT_FAILURE;
        }
        printf("[PARENT] Child process completed.\n");
    }
    return EXIT_SUCCESS;
}
