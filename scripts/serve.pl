use strict;
use warnings;
use IO::Socket::INET;
use File::Basename qw(dirname);
use Cwd qw(abs_path);

my $root = abs_path(dirname(dirname(__FILE__)));
my $port = $ARGV[0] || 4187;
my $server = IO::Socket::INET->new(
    LocalAddr => '127.0.0.1',
    LocalPort => $port,
    Proto => 'tcp',
    Listen => 12,
    ReuseAddr => 1
) or die "Cannot start server on port $port: $!";

my %mime = (
    html => 'text/html; charset=utf-8',
    css => 'text/css; charset=utf-8',
    js => 'text/javascript; charset=utf-8',
    json => 'application/json; charset=utf-8',
    xml => 'application/xml; charset=utf-8',
    txt => 'text/plain; charset=utf-8',
    webmanifest => 'application/manifest+json; charset=utf-8',
    ico => 'image/x-icon',
    png => 'image/png',
    jpg => 'image/jpeg',
    jpeg => 'image/jpeg',
    webp => 'image/webp',
    svg => 'image/svg+xml'
);

print "Wenxuan Xu's Blog is running at http://127.0.0.1:$port\n";
print "Press Ctrl+C to stop.\n";

while (my $client = $server->accept()) {
    $client->autoflush(1);
    my $request = <$client> || '';
    my ($method, $path) = $request =~ /^(GET|HEAD)\s+([^\s]+)/;
    while (my $header = <$client>) {
        last if $header =~ /^\r?\n$/;
    }
    unless ($method && $path) {
        print {$client} "HTTP/1.1 400 Bad Request\r\nConnection: close\r\n\r\n";
        close $client;
        next;
    }
    $path =~ s/%([0-9A-Fa-f]{2})/chr(hex($1))/eg;
    $path =~ s/\?.*$//;
    $path =~ s{^/+}{};
    if ($path =~ /(?:^|\/)\.\.(?:\/|$)/ || $path =~ /[\\\x00]/) {
        print {$client} "HTTP/1.1 403 Forbidden\r\nConnection: close\r\n\r\n";
        close $client;
        next;
    }
    my $file = "$root/$path";
    $file .= '/index.html' if -d $file;
    unless (-f $file) {
        print {$client} "HTTP/1.1 404 Not Found\r\nContent-Type: text/plain; charset=utf-8\r\nConnection: close\r\n\r\nNot found";
        close $client;
        next;
    }
    my ($extension) = $file =~ /\.([^.]+)$/;
    my $type = $mime{lc($extension || '')} || 'application/octet-stream';
    open my $fh, '<:raw', $file or do {
        print {$client} "HTTP/1.1 500 Internal Server Error\r\nConnection: close\r\n\r\n";
        close $client;
        next;
    };
    local $/;
    my $content = <$fh>;
    close $fh;
    print {$client} "HTTP/1.1 200 OK\r\nContent-Type: $type\r\nContent-Length: " . length($content) . "\r\nCache-Control: no-cache\r\nConnection: close\r\n\r\n";
    print {$client} $content if $method eq 'GET';
    close $client;
}
