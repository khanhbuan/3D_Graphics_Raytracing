
CXX := g++
CXXFLAGS := -std=c++17 -O2 -Wall -Wextra

TARGET := main
SRCS := main.cc
HEADERS := color.h vec3.h ray.h camera.h hittable.h hittable_list.h interval.h ray.h rtweekend.h sphere.h vec3.h
OBJS := $(SRCS:.cc=.o)

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CXX) $(CXXFLAGS) -o $@ $(OBJS)

%.o: %.cc $(HEADERS)
	$(CXX) $(CXXFLAGS) -c $< -o $@

run: $(TARGET)
	./$(TARGET) > output.ppm

clean:
	rm -f $(TARGET) $(OBJS) output.ppm
