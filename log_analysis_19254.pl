#!/usr/bin/perl
# Generated log analysis file
# Analysis date: Mon Nov  3 14:32:21 2025
# Total CRITICAL/FATAL errors: 0
# Total ERROR messages: 4
# Total WARNING messages: 1
# Log file processed: /workspace/test.log

my $critical_errors = 0;
my $total_errors = 4;
my $total_warnings = 1;
my $source_log = '/workspace/test.log';
my $total_issues = 5;

my @criticals = (
);

my @errors = (
    '2023-10-01 10:05:23 ERROR Database connection failed',
    '2023-10-01 10:12:30 ERROR Invalid credentials provided',
    '2023-10-01 10:18:45 ERROR File not found',
    '2023-10-01 10:25:33 ERROR Database connection failed',
);

my @warnings = (
    '2023-10-01 10:20:10 WARN Disk space low',
);

print "Log analysis results:\n";
print "File: $source_log\n";
print "Date: Mon Nov  3 14:32:21 2025\n";
print "Total CRITICAL/FATAL errors: $critical_errors\n";
print "Total ERROR messages: $total_errors\n";
print "Total WARNING messages: $total_warnings\n";
print "Total issues: $total_issues\n";

print "\nCritical/Fatal details:\n" if $critical_errors > 0;
foreach my $critical (\@criticals) {
    print "  [CRITICAL] $critical\n";
}

print "\nError details:\n" if $total_errors > 0;
foreach my $err (\@errors) {
    print "  [ERROR] $err\n";
}

print "\nWarning details:\n" if $total_warnings > 0;
foreach my $warn (\@warnings) {
    print "  [WARNING] $warn\n";
}
