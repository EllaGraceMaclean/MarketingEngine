#!/bin/sh
# Builds a complete slide file from a fragment that contains only the <section class="slide"> blocks.
# The colours, fonts, layouts and drawing library come from design/template.html.
# Usage (from the repository root):  sh design/assemble.sh <fragment.html> <output.html> ["Page title"]
set -e
template="$(dirname "$0")/template.html"
fragment="$1"
out="$2"
title="${3:-Slides}"
perl -0e '
  my ($t, $f, $title) = @ARGV;
  local $/;
  open(my $th, "<", $t) or die "cannot read template"; my $tpl = <$th>; close $th;
  open(my $fh, "<", $f) or die "cannot read fragment"; my $frag = <$fh>; close $fh;
  my ($head) = $tpl =~ /\A(.*?)<!-- 1 -->/s or die "template start marker not found";
  my ($tail) = $tpl =~ /(\n<script>.*)\z/s or die "template script not found";
  $head =~ s/<!--\n  SLIDE KIT TEMPLATE.*?-->\n//s;
  $head =~ s/<title>.*?<\/title>/<title>$title<\/title>/;
  print $head, $frag, $tail;
' "$template" "$fragment" "$title" > "$out"
echo "built $out"
