#!/bin/sh
# Removes the Ventrite cursors and brings the previous ones back.
exec sh "$(dirname -- "$0")/install.sh" --uninstall
