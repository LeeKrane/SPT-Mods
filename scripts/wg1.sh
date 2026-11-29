# Sourced; needs $host. wg1 start|stop: acts only when wg-quick-wg1 is not already in that
# state. sudo needs a terminal on taragarmr to ask for its password, hence ssh -t.
wg1() {
  local want=active
  [ "$1" = start ] || want=inactive
  [ "$(ssh "$host" systemctl is-active wg-quick-wg1)" = "$want" ] || ssh -t "$host" sudo systemctl "$1" wg-quick-wg1
}
