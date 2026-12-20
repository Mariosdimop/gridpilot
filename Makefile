CXX	= g++
CXXFLAGS	= -std=c++17 -Wall -Wextra -pedantic -g
SRCS	=$(wildcard *.cpp)
OBJS = $(SRCS:.cpp=.o)
TARGET	= project

#to $@ simainei ola ta aristera toy : (dld o stoxos) kai to ^ shmainei ola pou epireazoun ton stoxo (dejia apo to :)
$(TARGET): $(OBJS)
	$(CXX) $(CXXFLAGS) -o $@ $^

#amma allajw ena cpp file allazei kai to .o file pou en teli kanei trigger kai to target.TO $< einai gia ena .cpp kathe fora
#To -c leei dont link ston compiler
%.o : %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

#sbinei ta panta wste na to janakanei apo tin arxi 
clean:
	rm -f $(OBJS) $(TARGET)