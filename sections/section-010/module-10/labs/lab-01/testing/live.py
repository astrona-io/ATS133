# The lab's own checks. check.py runs this file with wants(), git(),
# exists(), read() and resolve() defined.
FIRST = '45dd172a6739db1fbc575a2f749b237ce195acb6'
SUPPLY_TREE = '37f3751c16679f27171e10e10fb5ab5ea7f418dc'
DRAFT = '# Draft\n\nIdeas for the next mission. Not ready to share.\n'

if wants('draft-unstaged'):
    require_repository()
    assert 'draft.md' not in git('ls-files').split(), 'draft.md is still staged'
    assert 'draft.md' not in git('ls-tree', '-r', '--name-only', 'HEAD').split(), 'draft.md is in the last commit'
    path = WORKSPACE + '/draft.md'
    assert exists(path), 'draft.md is no longer in the working tree'
    assert read(path) == DRAFT, 'The text of draft.md changed'

if wants('message-fixed'):
    require_repository()
    assert git('log', '-1', '--format=%s') == 'Add the supply list', 'The last commit message is not "Add the supply list"'
    assert resolve('HEAD~1') == FIRST, 'The last commit does not sit on "Add the mission brief"'
    assert len(commits()) == 2, 'The branch must hold exactly two commits'
    assert git('rev-parse', 'HEAD^{tree}') == SUPPLY_TREE, 'The files of the last commit changed'
