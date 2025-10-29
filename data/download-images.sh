#!/bin/bash

# Download images from Google URLs for Cafe Tinto
cd "/Users/m./berlinwebsites/129_Cafe Tinto/images/downloaded"

# Image URLs from CSV
urls=(
  "https://lh3.googleusercontent.com/gps-cs-s/AG0ilSwbOtdOgrpC-s1IlyVMFCbB0r3ZhYWuCnm8sZg6EScFHv34lSmN_lEktYAy5s3h31nHwdByBhTxM-VXyd0RkH2GuxvEn_y_SnahI3N4YgCv1DghtuJRwXONncpjkyy27XwImWufQQ=w1920-h1080-k-no"
  "https://lh3.googleusercontent.com/gps-cs-s/AG0ilSwf4Bae1hDd6PNdc-afgm58HWL6xlpm5LrEDnemG5h307cKQKxzkl7KK-RxdR7qjdWvIXhjNzH3KtxjJNiPfPfOdUkf-qygWP0Yh0iHIFbAoEY-vqvCshUMyNybp94UkHl1LBwq=w1920-h1080-k-no"
  "https://lh3.googleusercontent.com/gps-cs-s/AG0ilSyiSbkPvjeXmMWDCD6EAd0dmwh6ng0al0f88Y-wxA-321Eyi0dRgQRqsIKIJOoIYaNTjiJ6a4hMMaS7241XM3WS7sAH4F6u8yasnI2DioGM5CDbY8RKPqfqrWyoUpzEsF-LAj681puNrKch=w1920-h1080-k-no"
  "https://lh3.googleusercontent.com/gps-cs-s/AG0ilSxUM6tbs12Db76-INV7egOT-YA6s4k9BMCYidxKh-66O_6KmwIrZeJyfSVmiCykyETrznk3fEQAkAPvHcPuwIi0JH5Z3UvP9qFk8GkN1kVFKrIOXqwZJnM9lrdXlB8zNLaCyEQXCw=w1920-h1080-k-no"
  "https://lh3.googleusercontent.com/gps-cs-s/AG0ilSxNfwmlQFAjKOlJMmu_0PuJiK5SvEUm8-9RneYs73XxB0fr-lnd2aXgvOdTBdEQNazW_ofY2GNdKQSp1EHw2kb72ZhANQOLxTtWHRo40MepyFDbEv0_PKFqNOt-GoOJOgH-HlHVcg=w1920-h1080-k-no"
  "https://lh3.googleusercontent.com/gps-cs-s/AG0ilSyb5k8xmMmnWZPJkhICl8kE86ERhWdsnPPc-sb4KG1P_9Ss2PteovC6hFRBzGx-CqGHCc5M7WODw45XVnmpQgP5d5oYakHezo-CSxQ_jY_wQlJ3pKhCCO5gLxBr3IHqjMAOmBLChw=w1920-h1080-k-no"
  "https://lh3.googleusercontent.com/gps-cs-s/AG0ilSzpO9FJWfNveelQ7cgCaNp6Ann_0kVvhnmpmTLI-OUPP513UBJZWqMxuqUgXmmdQ0rTkG5wdu4bjLBUIvocQV-QIbGd2f5ia08YHNPdnRAyxcq1creW9qpahZch5Vcg2L0WUvz_=w1920-h1080-k-no"
  "https://lh3.googleusercontent.com/gps-cs-s/AG0ilSwKh8XwYErKTAY_Bx3yxGNetT3_3PlFWKWxaddQx57TdqWj1_GsAsAlwMOskXGiRgvicXA6IPsC2HEnn2BVwPqameCc6bcM1mCOx-Use3fP9yRiD0RVTI-Z-zSzF86EfxC65ckz9A=w1920-h1080-k-no"
  "https://lh3.googleusercontent.com/gps-cs-s/AG0ilSyjeLjcNUVrEUij_n1Pk3lSrq5dEquwIke_W_qIGghxD3Lk0YSVZDEXBt2HFNWfpru7mNhihS4PJ2oA1EAIBaVPV8eq_NJGz7znFkIkXE0zajVrbXB05jXp-xevELQih6sBAX4t=w1920-h1080-k-no"
  "https://lh3.googleusercontent.com/gps-cs-s/AG0ilSzbDQsft2Ta2C96IbJGpDi4vnJS8G-avFgVjNZP6Zg2cxkrlQMYMpj36pn9v1OYtFJTzrDml65ck_icKN0X2_Gzn0i45OCJ02ePWqba4DIvY-dvCKacC6JdJfgIFx-3LK3BPkMp=w1920-h1080-k-no"
)

# Download each image
counter=1
for url in "${urls[@]}"; do
  echo "Downloading image $counter..."
  curl -s -L "$url" -o "cafe-tinto-${counter}.jpg"
  counter=$((counter + 1))
done

echo "Downloaded ${#urls[@]} images successfully!"
