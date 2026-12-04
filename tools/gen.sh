#!/bin/zsh
# 1案をcodex(ChatGPT画像生成)で描く: tools/gen.sh <番号> [追加指示]。案の中身は tools/concepts.tsv
cd ~/mina-oubosan-logo-01
n=$1; line=$(grep "^$n	" tools/concepts.tsv); word=$(echo $line|cut -f3); desc=$(echo $line|cut -f4)
P="BRIEF: You are designing a logo for '応募さん' (Oubo-san, 'Mr. Entry'), a Japanese service that automatically enters prize campaigns / sweepstakes (懸賞) for its user. The name personifies a diligent helper who sends entries for you. It should feel lucky and exciting (like winning a prize) but tidy and trustworthy, not cheap or spammy. Flat vector style, clean shapes, no gradients, no photo, no 3D, no drop shadows, no glossy AI-illustration look.

TASK: Use your built-in image generation tool to create ONE landscape image (pure white background, not transparent) and save it as gen/$n.png.
Layout of the image (two separate groups with lots of white space between them):
- TOP group: a horizontal logo lockup = the mark on the left and the wordmark on the right, in one line. The wordmark text must be exactly: $word  (correct Japanese characters, no extra or missing strokes, no other text).
- BOTTOM group, centered: the same mark alone, simplified so it still reads at 16px (favicon version), no text.
No other text anywhere: no taglines, no English labels, no captions.
DESIGN: $desc
$2"
codex exec --skip-git-repo-check --sandbox workspace-write "$P" > gen/$n.log 2>&1
ls -la gen/$n.png
