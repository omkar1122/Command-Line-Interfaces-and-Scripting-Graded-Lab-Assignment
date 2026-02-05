#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {

    // This loop creates multiple child processes using fork().
    // Each iteration spawns a new child process.
    for (int i = 0; i < 3; i++) {

        pid_t pid = fork();
        // fork() creates a child process and returns its PID to the parent.

        if (pid == 0) {
            // This block executes in the child process.
            // The child terminates immediately to simulate a finished task.
            printf("Child process created with PID: %d\n", getpid());
            return 0;
        }
    }

    // This loop waits for all child processes to terminate.
    // wait() ensures that no zombie processes remain.
    pid_t child_pid;
    while ((child_pid = wait(NULL)) > 0) {
        printf("Parent cleaned up child process with PID: %d\n", child_pid);
        // The parent prints the PID of each child process it reaps.
    }

    // This statement marks the end of parent execution.
    // All child processes have been successfully cleaned up.
    return 0;
}
