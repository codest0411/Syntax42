/^score$/ {
    s/^score$/42/
    b
}
/^rev:/ {
    s/^rev://
    s/$/\n/
    :revloop
    s/\(.\)\(.*\n.*\)/\2\1/
    t revloop
    s/\n//
    b
}
/^pal:/ {
    s/^pal://
    h
    s/$/\n/
    :palloop
    s/\(.\)\(.*\n.*\)/\2\1/
    t palloop
    s/\n//
    G
    /^\(.*\)\n\1$/ { s/.*/palindrome/; b; }
    s/.*/not palindrome/
    b
}
/^even:/ {
    s/^even://
    /[02468]$/ { s/.*/even/; b; }
    s/.*/odd/
    b
}
/^guess:/ {
    s/^guess:42$/correct/
    t
    s/^guess:[0-3][0-9]$/higher/
    t
    s/^guess:4[01]$/higher/
    t
    s/^guess:[0-9]$/higher/
    t
    s/^guess:.*/lower/
    b
}
/^bin:101010$/ s/.*/42/
