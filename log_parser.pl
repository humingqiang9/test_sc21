#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    my $filename = '';
    for (1..10) {
        $filename .= substr($chars, rand(length($chars)), 1);
    }
    return $filename . '.pl';
}

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if the log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Hash to store error counts
my %error_counts = ();

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    
    # Look for lines containing ERROR
    if ($line =~ /ERROR/) {
        # Extract the error message part (after timestamp and "ERROR")
        if ($line =~ /\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2} ERROR (.+)/) {
            my $error_msg = $1;
            
            # Increment the count for this specific error
            $error_counts{$error_msg}++;
        } else {
            # If we can't parse the specific error, count the general ERROR occurrence
            $error_counts{'General ERROR'}++;
        }
    }
}

close($fh);

# Calculate total errors
my $total_errors = 0;
for my $count (values %error_counts) {
    $total_errors += $count;
}

# Generate a random filename for the output
my $output_filename = generate_random_filename();

# Open output file and write results
open(my $out_fh, '>', $output_filename) or die "Could not create output file '$output_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Log Analysis Results\n";
print $out_fh "# Generated from log file: $log_file\n\n";
print $out_fh "my \$total_errors = $total_errors;\n";
print $out_fh "my \%error_counts = (\n";

for my $error (sort keys %error_counts) {
    print $out_fh "    '$error' => $error_counts{$error},\n";
}

print $out_fh ");\n\n";
print $out_fh "# Print results\n";
print $out_fh "print \"Total Errors: \$total_errors\\n\";\n";
print $out_fh "print \"Error Details:\\n\";\n";
print $out_fh "for my \$error (sort keys \%error_counts) {\n";
print $out_fh "    print \"  \$error: \$error_counts{\$error}\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "Log analysis completed!\n";
print "Total errors found: $total_errors\n";
print "Results saved to: $output_filename\n";

# Print a summary of errors
print "\nError Summary:\n";
for my $error (sort keys %error_counts) {
    print "  $error: $error_counts{$error}\n";
}