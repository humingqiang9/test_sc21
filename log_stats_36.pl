#!/usr/bin/perl
# Generated log statistics file
# Total errors found: 4
# Log file processed: /workspace/test.log

my $total_errors = 4;
my $source_log = '/workspace/test.log';
my @errors = (
    '2023-10-01 10:05:23 ERROR Database connection failed',
    '2023-10-01 10:12:30 ERROR Invalid credentials provided',
    '2023-10-01 10:18:45 ERROR File not found',
    '2023-10-01 10:25:33 ERROR Database connection failed',
);

print "Log analysis results:\n";
print "Total errors: $total_errors\n";
print "Source log: $source_log\n";
print "Error details:\n";
foreach my $err (@errors) {
    print "  $err\n";
}
