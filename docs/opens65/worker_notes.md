# opens65 옮기기 지침 (docs/ledger_guide.md에 더해 지킨다)

- 규칙은 `VerifiedJudgeKr/Admin/PublicPension/Rules.lean` 한 곳에서 정한다. 작업자는 고치지 않는다. 규칙이 법원과 반대 결론을 내면 `rule_conflict`로 둔다.
- 값 필드는 모두 `Option`이다. `w.f = some …`만 전제로 쓴다. `= none`은 판결이 말하지 않은 사실을 단정하는 것이므로 쓰지 않는다.
- 다툰 점에 대한 법원의 평가를 `Assessments`로 받아 결론을 내지 않는다. 순환이다. 미증명으로 두고 이유를 "순환: …"으로 적는다. 평가 전제는 다투지 않은 점에만 쓴다.
- 결론 전체보다 약한 것만 되면 `unproved`로 두고 `partial`에 적는다. 쟁점의 결론과 관계없는 술어를 부분증명으로 부풀리지 않는다.
- 판결이 스스로 세운 법리로 증명하면 `doctrines_used`에 그 법리를 적는다. 생성기가 표시한다.
- `crimes`, `misconducts`, `acts`는 "전부"의 목록이다. 법원이 인정한 것을 빠짐없이 적고 `note`에 어느 문장들인지 적는다.
- 달은 `YYYYMM`(`dueFrom`), 날짜는 `YYYYMMDD`다. 판결이 날짜를 "경"이나 달로만 적었으면 `∃ d, w.x = some d ∧ …`처럼 말한 만큼만 적는다.
- 사건번호 하나에 쟁점이 둘이면 전제를 따로 적는다.
