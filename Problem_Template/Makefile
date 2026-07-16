# Program name
NAME = Problem_Template

# Compilers / Runtimes
CC = gcc
CXX = g++
JAVAC = javac
JAVA = java
CS = mcs
MONO = mono
PYTHON = python3


# Prevent file name conflicts
.PHONY: all c cpp java cs python clean


# Run all languages then clean
all: c cpp java cs python clean


# C
c:
	@if [ -f $(NAME).c ]; then \
		echo "===== C ====="; \
		$(CC) $(NAME).c -o $(NAME); \
		./$(NAME); \
		echo "----------------------------"; \
	fi


# C++
cpp:
	@if [ -f $(NAME).cpp ]; then \
		echo "===== C++ ====="; \
		$(CXX) $(NAME).cpp -o $(NAME)_cpp; \
		./$(NAME)_cpp; \
		echo "----------------------------"; \
	fi


# Java
java:
	@if [ -f $(NAME).java ]; then \
		echo "===== Java ====="; \
		$(JAVAC) $(NAME).java; \
		$(JAVA) $(NAME); \
		echo "----------------------------"; \
	fi


# C# using Mono
cs:
	@if [ -f $(NAME).cs ]; then \
		echo "===== C# ====="; \
		$(CS) $(NAME).cs; \
		$(MONO) $(NAME).exe; \
		echo "----------------------------"; \
	fi


# Python
python:
	@if [ -f $(NAME).py ]; then \
		echo "===== Python ====="; \
		$(PYTHON) $(NAME).py; \
		echo "----------------------------"; \
	fi


# Remove generated files
clean:
	@rm -f $(NAME)
	@rm -f $(NAME)_cpp
	@rm -f *.class
	@rm -f *.exe
	@echo "===== Clean completed ====="