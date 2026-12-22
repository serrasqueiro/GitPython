#!/bin/sh
#
# This is my hard-coded initialization


set -eu

echo "Setting myself as usual..."
if git remote get-url origin >/dev/null 2>&1; then
    git remote set-url origin git@github.com:serrasqueiro/GitPython
else
    git remote add origin git@github.com:serrasqueiro/GitPython
fi

echo
echo "Now the remote upstream, no upstream push to there..."
git remote add upstream git@github.com:gitpython-developers/GitPython.git && git remote set-url --push upstream no_push
RES=$?

# Exit code
[ $RES -gt 0 ] && echo "Bye... error-code: $RES"
exit $RES
