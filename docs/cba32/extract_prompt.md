# cba32 추출 지시

작업자(하위 에이전트)에게 준 지시다. 먼저 `docs/ledger_guide.md`, `VerifiedJudgeKr/Labor/CollectiveAgreement/Rules.lean`, `docs/cba32/rules.json`을 읽는다.

1. 맡은 판결의 전문(대장 `docs/cba32/ledger/<사건번호>.json`의 `sentences` 전부)을 읽는다. 판시사항만 보고 쓰지 않는다.
2. 쟁점을 정한다. 뼈대는 `<사건번호>-1` 하나다. 이 영역(단협 방식·유효기간·해지·실효 뒤 효력, 일반적 구속력, 찬반투표·조정, 직장폐쇄, 교섭창구 단일화·공정대표의무)의
   쟁점이 더 있으면 대장 파일의 `issues`에 `-2`, `-3` 뼈대(id, set은 `-1`과 같게, old_expect·old_note는 null)를 더한 뒤 만든다. 범위 밖 쟁점(통상임금, 해고 사유, 부당노동행위 구제기간)은 만들지 않는다.
   이 영역의 쟁점을 법원이 판단하지 않았으면 `-1`을 `undetermined`/`court_undetermined`로 두고 이유를 적는다.
3. 전제(`findings`)는 법원이 인정한 사실 구절만. 구절이 말하지 않은 것은 적지 않는다. `= none`은 쓰지 않는다. 날짜·수는 구절 그대로.
   "단체협약은 유효하게 존속 중이었다", "동종의 근로자이다", "직장폐쇄는 정당하다"처럼 결론을 말하는 구절을 원자 사실로 옮기지 않는다.
   `termExpired`, `halfFound`, `majorityFound`, `mediationClosed`, `lapseUndisputed`, `lockoutAfterStrike`, `eligible`은 법원이 사실로 인정했고 그 점이 다툰 쟁점이 아닐 때만 쓴다.
4. **순환 금지**: 평가적 술어(`defensive`, `genuineReturn`, `justified`, `undueHarm`, `unavoidable`, `occupationRisk`)가 바로 그 쟁점에서 다툰 점이면
   (`some true`/`some false`) 전제로 받지 말고 `unproved`(`other`)로 두고 이유를 "순환: …"으로 시작해 적는다. 이때 옮길 수 있는 `findings`는 옮기고, 되는 부분은 `partial`로 증명한다.
   그 평가가 다툼 없이 전제되었고 다툰 점은 그 효과(임금, 퇴거불응 등)이면 `assessments`로 받을 수 있다.
5. 규칙을 적용하면 법원과 반대가 되면 `rule_conflict`로 두고 그대로 적는다. 규칙에 맞추려고 사실을 고치지 않는다.
6. 파기환송에서 대법원이 결론을 낸 부분은 그 결론을 쓴다. 원심이 틀렸다고만 하고 결론을 미룬 것은 `undetermined`.
7. 법리를 썼으면 `doctrines_used`에 `rules.json`의 `doctrines` 이름을 적는다(출처가 그 판결 자신이면 도구가 따로 표시한다).
8. 주석 JSON은 `<임시 폴더>/<사건번호>.json`에 쓰고 `python3 scripts/ledger/build.py cba32 <사건번호> <주석>` → `lake env lean <파일>`(출력 없으면 통과).
9. `Rules.lean`, `rules.json`, `scripts/`, 다른 판결의 파일, git은 건드리지 않는다. `lake build`는 하지 않는다.
