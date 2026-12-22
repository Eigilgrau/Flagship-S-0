# Recheck the optional layout even when main.tex has not changed.
$go_mode = 1;
$out_dir = 'build';

# Keep the preview and auxiliary files local. Export only a finished PDF.
use Cwd qw(getcwd);
use File::Basename qw(basename);
use File::Copy qw(copy);
add_hook('compile_end', sub {
    our $compile_status;
    return unless $compile_status == 0 || $compile_status == 1;
    my $name = basename(getcwd());
    my $target = "../$name.pdf";
    copy('build/main.pdf', $target) or die "Cannot export $target: $!\n";
});
