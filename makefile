CXX      = g++
CXXFLAGS = -std=c++17 -Wall -O2 -Iincludes
LIBS     = -lssl -lcrypto

SRC = src/FieldElement.cpp \
      src/ECPoint.cpp \
      src/ScalarMul.cpp

# Part 1 -- benchmark binary
bench: mainbenchmark.cpp src/Benchmark.cpp $(SRC)
	$(CXX) $(CXXFLAGS) mainbenchmark.cpp src/Benchmark.cpp $(SRC) -o bench $(LIBS)

# Part 2 -- blockchain demo binary
chain: mainchain.cpp $(SRC)
	$(CXX) $(CXXFLAGS) mainchain.cpp $(SRC) -o chain $(LIBS)

# build both
all: bench chain

clean:
	rm -f bench chain
