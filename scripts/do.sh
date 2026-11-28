git add . && git commit -m "Testlang" && git push
gh run watch $(gh run list --json databaseId -q '.[0].databaseId')
gh run view $(gh run list --json databaseId -q '.[0].databaseId') --log > failed.log
cat failed.log
