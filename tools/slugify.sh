#!/usr/bin/env bash

# Swap accented letters for plain English ones, e.g. é -> e
# LC_ALL=C makes sed match exact bytes, so the result is the same on every machine
# The last two rules drop accents that are stored separately from their letter (common on macOS)
to_ascii() {
  printf '%s' "$1" | LC_ALL=C sed '
    s/à\|á\|â\|ã\|ä\|å\|ā\|ă\|ą/a/g;  s/À\|Á\|Â\|Ã\|Ä\|Å\|Ā\|Ă\|Ą/A/g
    s/ç\|ć\|č/c/g;                    s/Ç\|Ć\|Č/C/g
    s/ď\|đ\|ð/d/g;                    s/Ď\|Đ\|Ð/D/g
    s/è\|é\|ê\|ë\|ē\|ė\|ę\|ě/e/g;     s/È\|É\|Ê\|Ë\|Ē\|Ė\|Ę\|Ě/E/g
    s/ğ/g/g;                          s/Ğ/G/g
    s/ì\|í\|î\|ï\|ī\|į\|ı/i/g;        s/Ì\|Í\|Î\|Ï\|Ī\|Į\|İ/I/g
    s/ł\|ľ\|ĺ/l/g;                    s/Ł\|Ľ\|Ĺ/L/g
    s/ñ\|ń\|ň/n/g;                    s/Ñ\|Ń\|Ň/N/g
    s/ò\|ó\|ô\|õ\|ö\|ø\|ō\|ő/o/g;     s/Ò\|Ó\|Ô\|Õ\|Ö\|Ø\|Ō\|Ő/O/g
    s/ŕ\|ř/r/g;                       s/Ŕ\|Ř/R/g
    s/ś\|š\|ş\|ș/s/g;                 s/Ś\|Š\|Ş\|Ș/S/g
    s/ť\|ţ\|ț/t/g;                    s/Ť\|Ţ\|Ț/T/g
    s/ù\|ú\|û\|ü\|ū\|ů\|ű\|ų/u/g;     s/Ù\|Ú\|Û\|Ü\|Ū\|Ů\|Ű\|Ų/U/g
    s/ý\|ÿ/y/g;                       s/Ý\|Ÿ/Y/g
    s/ź\|ż\|ž/z/g;                    s/Ź\|Ż\|Ž/Z/g
    s/æ/ae/g; s/Æ/AE/g; s/œ/oe/g; s/Œ/OE/g; s/ß/ss/g; s/þ/th/g; s/Þ/TH/g
    s/\xcc[\x80-\xbf]//g
    s/\xcd[\x80-\xaf]//g
  '
}

# Get slug from title name by making lowercase and turning bad chars into '-'
# The result only contains a-z, 0-9 and '-'
# A slug passed in comes out unchanged
slugify() {
  to_ascii "$1" |
    LC_ALL=C tr '[:upper:]' '[:lower:]' |
    LC_ALL=C sed "s/'//g; s/‘//g; s/’//g; s/[^a-z0-9]\{1,\}/-/g; s/^-//; s/-$//"
}
