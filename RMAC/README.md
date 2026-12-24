## Compilation directives
- rmac -ps example.s                             # assemble and link → EXAMPLE.PRG
- rmac -p bugs shift images                      # Successive source files named concatenation
- rmac -lzorf -y95 -o tmp -ehack -Ddebug=123 -ps example    # Take a deep breath - you got all that?
- rmac +oall -px -v -s test.s68                  # incorrect assembly of an instruction when enabling all optimizations.

## Issues
- https://www.atari-forum.com/viewtopic.php?p=497432
- https://rmac.is-slick.com/manual/rmac.html#error-messages
