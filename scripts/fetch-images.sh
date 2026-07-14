#!/usr/bin/env bash
# Downloads placeholder photography into src/assets/img.
# Primary source: Unsplash (themed). Fallback: Picsum grayscale (reliable, tonally consistent).
# Every asset is documented as a swap-point in ASSETS.md.
set -u
DIR="src/assets/img"
mkdir -p "$DIR"
W=2000; Q=80

# filename|unsplash_photo_id|picsum_seed
MAP=(
  "hero-home.jpg|photo-1544551763-46a013bb70d5|hero-home"
  "about-hero.jpg|photo-1505118380757-91f5f5632de0|about-hero"
  "portal-hero.jpg|photo-1520250497591-112f2f40a3f4|portal-hero"
  "vessel-aurelia.jpg|photo-1559599189-fe84dea4eb79|vessel-aurelia"
  "vessel-sirocco.jpg|photo-1567899378494-47b22a2ae96a|vessel-sirocco"
  "vessel-polaris.jpg|photo-1531176175280-33e81a1a3e2e|vessel-polaris"
  "vessel-saphir.jpg|photo-1548574505-5e239809ee19|vessel-saphir"
  "voyage-aegean.jpg|photo-1533105079780-92b9be482077|voyage-aegean"
  "voyage-danube.jpg|photo-1541849546-216549ae216d|voyage-danube"
  "voyage-nile.jpg|photo-1539768942893-daf53e448371|voyage-nile"
  "voyage-mekong.jpg|photo-1528127269322-539801943592|voyage-mekong"
  "voyage-fjords.jpg|photo-1531366936337-7c912a4589a7|voyage-fjords"
  "voyage-antarctica.jpg|photo-1551415923-a2297c7fda79|voyage-antarctica"
  "suite-interior.jpg|photo-1618773928121-c32242e63f39|suite-interior"
  "dining.jpg|photo-1414235077428-338989a2e8c0|dining"
  "deck.jpg|photo-1505577058444-a3dab90d4253|deck"
  "cabin-detail.jpg|photo-1522708323590-d24dbb6b0267|cabin-detail"
  "journal-advisory.jpg|photo-1507525428034-b723cf961d3e|journal-advisory"
  "journal-launch.jpg|photo-1516426122078-c23e76319801|journal-launch"
  "journal-destination.jpg|photo-1493246507139-91e8fad9978e|journal-destination"
)

ok=0; fb=0
for entry in "${MAP[@]}"; do
  IFS='|' read -r fn id seed <<< "$entry"
  out="$DIR/$fn"
  url="https://images.unsplash.com/${id}?auto=format&fit=crop&w=${W}&q=${Q}"
  curl -s -L --max-time 40 -o "$out" "$url"
  sz=$(wc -c < "$out" 2>/dev/null || echo 0)
  magic=$(head -c 2 "$out" | xxd -p 2>/dev/null)
  if [ "$sz" -gt 25000 ] && [ "$magic" = "ffd8" ]; then
    echo "OK    $fn ($((sz/1024))KB)"
    ok=$((ok+1))
  else
    # fallback: grayscale picsum, tonally consistent with the dark theme
    curl -s -L --max-time 40 -o "$out" "https://picsum.photos/seed/${seed}/${W}/1333?grayscale"
    sz=$(wc -c < "$out" 2>/dev/null || echo 0)
    echo "FB    $fn -> picsum ($((sz/1024))KB)"
    fb=$((fb+1))
  fi
done
echo "----"
echo "themed=$ok fallback=$fb total=${#MAP[@]}"