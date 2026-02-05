#include <stdio.h>
#include <unistd.h>
#include <signal.h>
#include <stdlib.h>

volatile sig_atomic_t sigterm_received = 0;
volatile sig_atomic_t sigint_received = 0;

void handle_sigterm(int sig) {
    // This signal handler is executed when SIGTERM is received.
    // It sets a flag indicating SIGTERM was handled.
    sigterm_received = 1;
    printf("Parent received SIGTERM signal.\n");
}

void handle_sigint(int sig) {
    // This signal handler is executed when SIGINT is received.
    // It sets a flag indicating SIGINT was handled.
    sigint_received = 1;
    printf("Parent received SIGINT signal.\n");
}

int main() {

    // This command registers the SIGTERM signal handler.
    // It ensures the parent reacts properly when SIGTERM is received.
    signal(SIGTERM, handle_sigterm);

    // This command registers the SIGINT signal handler.
    // It allows the parent to handle SIGINT differently.
    signal(SIGINT, handle_sigint);

    // This fork creates the first child process.
    // The child will send SIGTERM after 5 seconds.
    if (fork() == 0) {
        sleep(5);
        kill(getppid(), SIGTERM);
        // SIGTERM is sent to the parent process after 5 seconds.
        exit(0);
    }

    // This fork creates the second child process.
    // The child will send SIGINT after 10 seconds.
    if (fork() == 0) {
        sleep(10);
        kill(getppid(), SIGINT);
        // SIGINT is sent to the parent process after 10 seconds.
        exit(0);
    }

    // This loop keeps the parent process running indefinitely.
    // It waits for signals to arrive.
    while (1) {
        pause();
        // pause() suspends execution until a signal is received.

        if (sigterm_received) {
            printf("Parent handled SIGTERM gracefully and continues running.\n");
            sigterm_received = 0;
        }

        if (sigint_received) {
            printf("Parent handled SIGINT and is exiting gracefully.\n");
            break;
        }
    }

    // This message confirms the parent is exiting cleanly.
    // All signals have been handled successfully.
    printf("Parent process exiting gracefully.\n");
    return 0;
}
