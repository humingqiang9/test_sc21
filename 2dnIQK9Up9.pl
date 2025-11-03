#!/usr/bin/perl
# Log Analysis Results
# Generated from log file: /workspace/sample.log

my $total_errors = 4;
my %error_counts = (
    'Database connection failed' => 2,
    'File not found: config.txt' => 1,
    'Invalid user credentials' => 1,
);

# Print results
print "Total Errors: $total_errors\n";
print "Error Details:\n";
for my $error (sort keys %error_counts) {
    print "  $error: $error_counts{$error}\n";
}
