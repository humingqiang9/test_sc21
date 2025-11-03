#!/usr/bin/perl
use strict;
use warnings;

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /ERROR/) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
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

my ($error_count, $error_lines_ref) = count_errors($log_file);

print "Total errors found: $error_count\n";
print "\nError details:\n";
foreach my $error_line (@$error_lines_ref) {
    print "$error_line\n";
}

# Save results to a random-named Perl file
my $random_name = "log_stats_" . int(rand(10000)) . ".pl";
open(my $out_fh, '>', $random_name) or die "Could not create output file '$random_name': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Generated log statistics file\n";
print $out_fh "# Total errors found: $error_count\n";
print $out_fh "# Log file processed: $log_file\n\n";

print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \$source_log = '$log_file';\n";
print $out_fh "my \@errors = (\n";
foreach my $error_line (@$error_lines_ref) {
    print $out_fh "    '" . escape_single_quotes($error_line) . "',\n";
}
print $out_fh ");\n\n";

print $out_fh "print \"Log analysis results:\\n\";\n";
print $out_fh "print \"Total errors: \$total_errors\\n\";\n";
print $out_fh "print \"Source log: \$source_log\\n\";\n";
print $out_fh "print \"Error details:\\n\";\n";
print $out_fh "foreach my \$err (\@errors) {\n";
print $out_fh "    print \"  \$err\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "\nResults saved to: $random_name\n";

# Helper function to escape single quotes in strings
sub escape_single_quotes {
    my $str = shift;
    $str =~ s/'/\\'/g;
    return $str;
}