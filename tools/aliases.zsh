alias ro-bot-releases="heroku releases -a radiant-garden-91913"
alias ro-meet-me="echo https://calendar.app.google/ZF6iWndUS3uRVow78 | pbcopy"
alias ro-server="ssh mauro@167.99.34.163"

# peer-review project board
alias ro-project-browse="gh project view 12 -w --owner ropensci"
alias ro-project-query="gh project item-list 12 --owner ropensci --query"
alias ro-project-status='STRING="assignee:@me iteration:@current" && echo $STRING && ro-project-query $STRING --field "Status"'
# gh scoped to specific repos
alias ro-gh-review="gh -R ropensci/software-review"
alias ro-gh-review-meta="gh -R ropensci/software-review-meta"
alias ro-email="echo 'reviewtools@ropensci.org'; echo https://groups.google.com/a/ropensci.org/g/reviewtools/about"

alias ro-url-airtable-eic-rotation='echo https://airtable.com/app8dssb6a7PG6Vwj/tblicWp7nb1VCs9Zz/viwueKpkievjFhehj'
alias test_all='RRT_TEST_ALL=true'

# Drop oh-my-zsh gcm alias so the tools/bin/buffy-trunk command runs instead
unalias gcm 2>/dev/null
alias gcm=buffy-trunk
alias buffy-test-submission="Rscript -e \"devtools::load_all('script/vampire'); test_buffy(presubmission = FALSE)\""
alias buffy-test-pre-submission="Rscript -e \"devtools::load_all('script/vampire'); test_buffy(presubmission = TRUE)\""
alias buffy-pr="gh pr create -B ropensci"
alias buffy-site="open script/vampire/docs/index.html"
alias buffy-build-site='Rscript -e "pkgdown::build_site(\"script/vampire\")" && buffy-site'

