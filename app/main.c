#include <stdio.h>
#include <unistd.h>
#include <sys/syscall.h>
#include <stdlib.h>

#define __NR_casino_bet 471
#define __NR_casino_status 472

#define CASINO_STATUS_BALANCE 2
#define CASINO_STATUS_RANSOM_DEMAND 4

enum casino_bet_result {
	CASINO_BET_NO_MONEY = 0,
	CASINO_BET_CORRECT = 1,
	CASINO_BET_INCORRECT = 2,
	CASINO_BET_ALREADY_WON = 3,
};

struct status {
  long balance;
  long ransom_demand;
};

struct bet_info {
  long amount;
  long guess;
};

void casino_status(struct status * status, long mask) {
  long ret = syscall(__NR_casino_status, status, mask);
  if (ret < 0) {
    perror("cannot read casino status");
    exit(1);
  }
}

long casino_bet(struct bet_info * bet, long * result) {
  long ret = syscall(__NR_casino_bet, bet, result);
  if (ret < 0) {
    perror("cannot bet");
    exit(1);
  }
  return ret;
}

int main(void)
{
  struct status status;
  
  casino_status(&status, CASINO_STATUS_RANSOM_DEMAND);

  puts("your chip has been compromised");
  printf("get to $%ld to start using your chip\n", status.ransom_demand);
  puts("bet format is '<0|1> <amount>'");

  for (;;) {
    casino_status(&status, CASINO_STATUS_BALANCE);
    if (status.balance >= status.ransom_demand) {
      puts("Congrats!");
      exit(0);
    }
    printf("balance: $%ld\n", status.balance);
    printf("bet> ");
    fflush(stdout);

    struct bet_info bet;
    if (scanf("%ld %ld", &bet.guess, &bet.amount) < 2) {
      puts("invalid bet");
      continue;
    }

    long result;
    casino_bet(&bet, &result);

    if (result == CASINO_BET_CORRECT) {
      puts("correct!");
    } else if (result == CASINO_BET_INCORRECT) {
      puts("incorrect!");
    } else if (result == CASINO_BET_NO_MONEY) {
      puts("insufficient balance");
    } else if (result == CASINO_BET_ALREADY_WON) {
      puts("already won");
    } else {
      printf("unknown result %ld\n", result);
    }
  }

	return 0;
}
