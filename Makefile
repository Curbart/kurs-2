# Змінні
CC=g++
CFLAGS=-I.

# Головна ціль: зібрати програму
all: app

# Збираємо бібліотеку (статичну)
libcalc.a: calc.o
	ar rcs libcalc.a calc.o

# Компілюємо об'єктний файл
calc.o: calc.cpp
	$(CC) -c calc.cpp -o calc.o

# Збираємо фінальний файл, з'єднуючи main з бібліотекою
app: main.cpp libcalc.a
	$(CC) main.cpp -L. -lcalc -o app

# Команда для очищення проекту
clean:
	rm -rf *.o *.a app