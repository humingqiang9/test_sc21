#!/usr/bin/perl
use strict;
use warnings;

# Check if filename is provided
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if file exists and is readable
unless (-e $filename && -r _) {
    die "Error: Cannot read file '$filename'\n";
}

# Read file and count word frequencies
my %word_freq;
open my $fh, '<', $filename or die "Cannot open '$filename': $!\n";

while (my $line = <$fh>) {
    # Remove trailing newline
    chomp $line;
    
    # Split line into words (words are sequences of alphanumeric characters)
    my @words = split /\W+/, $line;
    
    # Count each word (convert to lowercase for case-insensitive counting)
    foreach my $word (@words) {
        next unless $word;  # Skip empty strings
        $word = lc($word);  # Convert to lowercase
        $word_freq{$word}++;
    }
}

close $fh;

# Print word frequencies in descending order
print "Word Frequency Analysis:\n";
print "=" x 40 . "\n";

# Sort by frequency (descending), then alphabetically
foreach my $word (sort { 
    $word_freq{$b} <=> $word_freq{$a} || $a cmp $b 
} keys %word_freq) {
    printf "%-20s : %d\n", $word, $word_freq{$word};
}

print "=" x 40 . "\n";
print "Total unique words: " . scalar(keys %word_freq) . "\n";