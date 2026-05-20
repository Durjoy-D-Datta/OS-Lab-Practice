#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    int a, b, choice;
    pid_t pid;

    printf("Enter first number: ");
    scanf("%d", &a);

    printf("Enter second number: ");
    scanf("%d", &b);

    printf("1. Addition\n");
    printf("2. Subtraction\n");
    printf("Enter your choice: ");
    scanf("%d", &choice);

    pid = fork();

    if (pid < 0)
    {
        printf("Fork failed\n");
        exit(1);
    }
    else if (pid == 0)
    {
        printf("\nChild process created\n");
        printf("Child PID: %d\n", getpid());
        printf("Parent PID: %d\n", getppid());

        sleep(2);

        if (choice == 1)
        {
            printf("Addition = %d\n", a + b);
        }
        else if (choice == 2)
        {
            printf("Subtraction = %d\n", a - b);
        }
        else
        {
            printf("Invalid choice\n");
        }

        printf("Child process exiting...\n");
        exit(0);
    }
    else
    {
        wait(NULL);
        printf("Parent PID: %d\n", getpid());
        printf("Child process completed\n");
    }

}