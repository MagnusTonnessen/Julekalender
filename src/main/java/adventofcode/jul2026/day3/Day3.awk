{
    for (column = 1; column <= length($0); column++) {
        if (substr($0, column, 1) == "#") {
            tree[NR, column] = 1
            row[++trees] = NR
            col[trees] = column
        }
    }
}

END {
    aligned = 0
    squares = 0
    for (start = 1; start < trees; start++) {
        for (nextTree = start + 1; nextTree <= trees; nextTree++) {
            right = col[nextTree] - col[start]
            if (right <= 0)
                continue

            down = row[nextTree] - row[start]
            if (((row[start] + right), (col[start] - down)) in tree &&
                ((row[nextTree] + right), (col[nextTree] - down)) in tree) {
                squares++
                if (down == 0)
                    aligned++
            }
        }
    }
    print aligned
    print squares
}
