CC=gcc
# Update to gtk4
CFLAGS=-Wall -Wextra -g `pkg-config --cflags gtk4`
LIBS=`pkg-config --libs gtk4` -ldl -lpthread

all: AtingleUI injector injected_lib.so

AtingleUI: AtingleUI.c
	$(CC) $(CFLAGS) AtingleUI.c -o AtingleUI $(LIBS)

injector: Injector.c
	$(CC) $(CFLAGS) Injector.c -o injector

injected_lib.so: injected_lib.c
	$(CC) -fPIC -shared injected_lib.c -o injected_lib.so -ldl

clean:
	rm -f AtingleUI injector injected_lib.so
