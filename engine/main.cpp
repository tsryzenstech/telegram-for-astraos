// Telegram (for astraOS): the bridge to TDLib.
// Every line that comes in is an order in the JSON of TDLib (https://core.telegram.org/tdlib),
// every line that goes out is an answer or news. It knows nothing else, keeps nothing itself
// and ends when the app does.
#include <td/telegram/td_json_client.h>

#include <atomic>
#include <chrono>
#include <cstdio>
#include <cstring>
#include <iostream>
#include <string>
#include <thread>

static void say(const char *s) {
  std::fputs(s, stdout);
  std::fputc('\n', stdout);
  std::fflush(stdout);
}

int main(int argc, char **argv) {
  if (argc > 1 && std::strcmp(argv[1], "--version") == 0) {
    const char *v = td_execute(R"({"@type":"getOption","name":"version"})");
    std::puts(v ? v : "?");
    return 0;
  }
  // Only what is fatal is written down: what people say to each other never is.
  td_execute(R"({"@type":"setLogVerbosityLevel","new_verbosity_level":0})");
  std::ios::sync_with_stdio(false);
  const int id = td_create_client_id();
  std::atomic<bool> closed{false};
  std::thread ears([&] {
    while (!closed) {
      const char *s = td_receive(1.0);
      if (!s) continue;
      say(s);
      if (std::strstr(s, "\"authorizationStateClosed\"")) closed = true;
    }
  });
  td_send(id, R"({"@type":"getOption","name":"version","@extra":"hello"})");
  std::string line;
  while (!closed && std::getline(std::cin, line)) {
    if (!line.empty()) td_send(id, line.c_str());
  }
  if (!closed) td_send(id, R"({"@type":"close"})");
  // (what is on the disk is written down first; that takes a moment, never long)
  for (int i = 0; i < 80 && !closed; i++) std::this_thread::sleep_for(std::chrono::milliseconds(100));
  closed = true;
  ears.join();
  return 0;
}
