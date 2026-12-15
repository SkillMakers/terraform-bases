#!/bin/bash
# Terraform 1.17.3 dans son image officielle, branche sur le Docker du poste.
export MSYS_NO_PATHCONV=1
docker run --rm -v "$(cygpath -m "$PWD")":/demo -w /demo -v /var/run/docker.sock:/var/run/docker.sock hashicorp/terraform:1.17.3 "$@" -no-color
