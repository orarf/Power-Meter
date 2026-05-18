#include <iostream>
#include "ThingsBoardClient.h"

int main(int argc, char *argv[]) {
    if (argc < 3) {
        std::cerr << "Usage: " << argv[0] << " <TB_TOKEN> <HOST:PORT>\n";
        return 1;
    }
    try {
        ThingsBoardClient tb(argv[1], argv[2]);
        std::cout << "Connecting to ThingsBoard...\n";
        tb.connect();
        std::cout << "Connected successfully!\n";
        tb.disconnect();
        return 0;
    } catch (const std::exception &e) {
        std::cerr << "Connection failed: " << e.what() << std::endl;
        return 2;
    }
}
