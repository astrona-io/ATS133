# The lab's own checks. check.py runs this file with wants(), git(),
# exists(), commits(), resolve() and status_lines() defined.
EXPOSURE = 'df7cdb85d61b228b2e25974866825f82abada8ea'
BACKUP = '8fcaa1cfbb1815cae6b7855f32c56c73430ac6fc'
TEST_PHOTOS = 'ec757f4e4647bb6536cab96f057db268b111f784'

if wants('local-commit-removed'):
    require_repository()
    assert TEST_PHOTOS not in commits('main'), 'The commit "Add the test photo list" is still on main'
    assert not exists(WORKSPACE + '/test-photos.md'), 'test-photos.md is still in the working tree'
    assert status_lines() == [], 'The working tree is not clean'

if wants('exposure-reverted'):
    require_repository()
    history = commits('main')
    assert EXPOSURE in history and BACKUP in history, 'The shared commits must stay in the history'
    assert resolve('main~1') == BACKUP, 'The newest commit does not sit directly on "Add the backup site"'
    assert git('log', '-1', '--format=%s', 'main') == 'Revert "Change the camera exposure"', 'The newest commit is not the revert of "Change the camera exposure"'
    assert changed_files('main') == ['camera.md'], 'The revert must change only camera.md'
    assert git('show', 'main:camera.md') == '# Camera\n\nExposure: 1/250 s', 'camera.md does not have the exposure from before the change'
