#!/usr/bin/perl
# Generated script with error analysis results
# Log file analyzed: /workspace/sample.log
# Total errors found: 4

my $error_count = 4;
my @errors = (
    "ERROR: Database connection failed",
    "ERROR: Failed to process request",
    "ERROR: Authentication error",
    "ERROR: Timeout occurred",
);

print "Error count: $error_count\n";
print "Errors found in log: \n";
foreach my $error (@errors) {
    print "  $error\n";
}
