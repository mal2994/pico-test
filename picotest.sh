picotest() {
  # this works on WSL
  # pico8 test.p8 | node /mnt/c/Users/rober/AppData/Roaming/pico-8/carts/pico-test/index.js

  # this works on linux
  pico8 -x test.p8 | node /home/rob/Documents/carts/pico-test/index.js
}

# mywatch() {
#     if [ -z "$1" ]; then
#         echo "Usage: watch <command>"
#         return 1
#     fi
#     while true; do
#         clear
#         date
#         echo "--------------------"
#         # srry for hardcoding picotest into this lol.
#         timeout 5 bash -c ". /home/rob/Documents/carts/pico-test/picotest.sh; $@"
#         sleep 2
#     done
# }