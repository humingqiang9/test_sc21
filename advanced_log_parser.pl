#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    my $error_count = 0;
    my $warning_count = 0;
    my $critical_count = 0;
    my @error_lines = ();
    my @warning_lines = ();
    my @critical_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /CRITICAL|FATAL/) {
            $critical_count++;
            push @critical_lines, $line;
        } elsif ($line =~ /ERROR/) {
            $error_count++;
            push @error_lines, $line;
        } elsif ($line =~ /WARN|WARNING/) {
            $warning_count++;
            push @warning_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, $warning_count, $critical_count, \@error_lines, \@warning_lines, \@critical_lines);
}

# Main script
if (@ARGV < 1) {
    print "Usage: $0 <log_file>\n";
    exit 1;
}

my $log_file = $ARGV[0];

if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

my ($error_count, $warning_count, $critical_count, $error_lines_ref, $warning_lines_ref, $critical_lines_ref) = count_errors($log_file);

print "Log analysis results for: $log_file\n";
print "Total CRITICAL/FATAL errors: $critical_count\n";
print "Total ERROR messages: $error_count\n";
print "Total WARNING messages: $warning_count\n";
print "Total issues: " . ($critical_count + $error_count + $warning_count) . "\n\n";

print "Critical/Fatal details:\n" if $critical_count > 0;
foreach my $critical_line (@$critical_lines_ref) {
    print "  [CRITICAL] $critical_line\n";
}

print "\nError details:\n" if $error_count > 0;
foreach my $error_line (@$error_lines_ref) {
    print "  [ERROR] $error_line\n";
}

print "\nWarning details:\n" if $warning_count > 0;
foreach my $warning_line (@$warning_lines_ref) {
    print "  [WARNING] $warning_line\n";
}

# Save results to a random-named Perl file
my $random_name = "log_analysis_" . int(rand(100000)) . ".pl";
open(my $out_fh, '>', $random_name) or die "Could not create output file '$random_name': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Generated log analysis file\n";
print $out_fh "# Analysis date: " . localtime() . "\n";
print $out_fh "# Total CRITICAL/FATAL errors: $critical_count\n";
print $out_fh "# Total ERROR messages: $error_count\n";
print $out_fh "# Total WARNING messages: $warning_count\n";
print $out_fh "# Log file processed: $log_file\n\n";

print $out_fh "my \$critical_errors = $critical_count;\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \$total_warnings = $warning_count;\n";
print $out_fh "my \$source_log = '$log_file';\n";
print $out_fh "my \$total_issues = " . ($critical_count + $error_count + $warning_count) . ";\n\n";

print $out_fh "my \@criticals = (\n";
foreach my $critical_line (@$critical_lines_ref) {
    print $out_fh "    '" . escape_single_quotes($critical_line) . "',\n";
}
print $out_fh ");\n\n";

print $out_fh "my \@errors = (\n";
foreach my $error_line (@$error_lines_ref) {
    print $out_fh "    '" . escape_single_quotes($error_line) . "',\n";
}
print $out_fh ");\n\n";

print $out_fh "my \@warnings = (\n";
foreach my $warning_line (@$warning_lines_ref) {
    print $out_fh "    '" . escape_single_quotes($warning_line) . "',\n";
}
print $out_fh ");\n\n";

print $out_fh "print \"Log analysis results:\\n\";\n";
print $out_fh "print \"File: \$source_log\\n\";\n";
print $out_fh "print \"Date: " . localtime() . "\\n\";\n";
print $out_fh "print \"Total CRITICAL/FATAL errors: \$critical_errors\\n\";\n";
print $out_fh "print \"Total ERROR messages: \$total_errors\\n\";\n";
print $out_fh "print \"Total WARNING messages: \$total_warnings\\n\";\n";
print $out_fh "print \"Total issues: \$total_issues\\n\";\n\n";

print $out_fh "print \"\\nCritical/Fatal details:\\n\" if \$critical_errors > 0;\n";
print $out_fh 'foreach my $critical (@criticals) {' . "\n";
print $out_fh '    print "  [CRITICAL] $critical\n";' . "\n";
print $out_fh "}\n\n";

print $out_fh 'print "\nError details:\n" if $total_errors > 0;' . "\n";
print $out_fh 'foreach my $err (@errors) {' . "\n";
print $out_fh '    print "  [ERROR] $err\n";' . "\n";
print $out_fh "}\n\n";

print $out_fh 'print "\nWarning details:\n" if $total_warnings > 0;' . "\n";
print $out_fh 'foreach my $warn (@warnings) {' . "\n";
print $out_fh '    print "  [WARNING] $warn\n";' . "\n";
print $out_fh "}\n";

close($out_fh);

print "\nDetailed results saved to: $random_name\n";

# Helper function to escape single quotes in strings
sub escape_single_quotes {
    my $str = shift;
    $str =~ s/'/\\'/g;
    return $str;
}