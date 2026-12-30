import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울고등법원 1987-04-02 선고 86나3345 (주식인수무효확인청구사건)

원문: precedent-kr `민사/하급심/서울고등법원_1987-04-02_86나3345.md` (sha256 `ac4c7343accbfccf…`).
문장 대장: `docs/corpnull429/ledger/86나3345.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C86Na3345

namespace I1

/-!
## 쟁점 86나3345-1 — hold-out(사후 검증)

법원의 결론: 무효의 소가 아닌 방법으로 다툴 수 없다
[s14] 원문: "위 신주발행무효의 소에 의하지 않은 원고들의 이 사건 신주인수무효의 소는 부적법하거나 권리보호의 이익이 없는 소라 할 것이다"

**미증명** (no_facts): 법원은 원고들의 주장 자체만으로 소가 부적법하다고 판단해, 인수·납입·등기로 발행의 실체가 있었다는 인정사실이 없다(원고들은 주금 납입이 없었다고 주장했다). 특정인의 신주인수만 떼어 무효확인을 구하는 소는 규칙의 다투는 방법(indirect: 발행의 전제인 결의를 다투거나 다른 소송에서 공격방어방법으로 주장)과도 꼭 맞지 않는다.
-/

end I1

end VJK.Civil.CorpNullity.Cases.C86Na3345
