#!/usr/bin/perl
use strict;
use warnings;

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    my $error_count = 0;
    my @error_lines = ();
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /ERROR:/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# Function to generate a random filename
sub generate_random_filename {
    my $length = 10;
    my $chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    my $filename = '';
    
    for (1..$length) {
        $filename .= substr($chars, rand(length($chars)), 1);
    }
    
    return $filename . '.pl';
}

# Main script
if (@ARGV != 1) {
    print "Usage: $0 <log_file>\n";
    print "Example: $0 sample.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

my ($error_count, $error_lines_ref) = count_errors($log_file);

print "Total errors found: $error_count\n";
print "\nError lines:\n";
foreach my $line (@$error_lines_ref) {
    print "$line\n";
}

# Generate a random filename for the output script
my $random_filename = generate_random_filename();
print "\nSaving results to: $random_filename\n";

# Create a new Perl script with the results
open(my $out_fh, '>', $random_filename) or die "Could not create file '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Generated script with error analysis results\n";
print $out_fh "# Log file analyzed: $log_file\n";
print $out_fh "# Total errors found: $error_count\n\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \@errors = (\n";

foreach my $line (@$error_lines_ref) {
    print $out_fh "    \"" . escape_string($line) . "\",\n";
}

print $out_fh ");\n\n";
print $out_fh "print \"Error count: \$error_count\\n\";\n";
print $out_fh "print \"Errors found in log: \\n\";\n";
print $out_fh "foreach my \$error (\@errors) {\n";
print $out_fh "    print \"  \$error\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "Script saved successfully!\n";

# Helper function to escape special characters in strings
sub escape_string {
    my $str = shift;
    $str =~ s/\\/\\\\/g;  # Escape backslashes
    $str =~ s/"/\\"/g;    # Escape double quotes
    return $str;
}