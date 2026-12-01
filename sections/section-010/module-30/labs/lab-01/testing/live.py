# The lab's own checks. check.py runs this file with wants(), git(),
# exists(), read(), resolve() and status_lines() defined.
SCHEDULE = '12d504d2bfe2a1be643274d4deb921e55af0ac38'
FILES = {
    'battery.md': '# Battery\n\nCapacity: 48 hours\n',
    'schedule.md': '# Signal schedule\n\nEvery 50 seconds\n',
}

if wants('commits-recovered'):
    require_repository()
    assert resolve('main') == SCHEDULE, 'main does not point at "Add the signal schedule"'

if wants('files-restored'):
    require_repository()
    for name, text in FILES.items():
        path = WORKSPACE + '/' + name
        assert exists(path), name + ' is missing from the working tree'
        assert read(path) == text, 'The text of ' + name + ' is not the committed text'
    assert status_lines() == [], 'The working tree or the staging area has changes'
