import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1984-04-10 선고 81누48 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-04-10_81누48.md` (sha256 `c5aa76cb184079b1…`).
문장 대장: `docs/pit80/ledger/81누48.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C81Nu48

namespace I2

/-!
## 쟁점 81누48-2 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s12] 원문: "원심이 소론 소득표준율표상의 높은 율에 따라 소득금액을 추계하여서 한 피고의 과세처분이 위법하다고 본 조치는 결과적으로 정당하고"

**미증명** (rule_gap): [규칙 추가 검토에서 내림] 결론은 높은 율에 의한 추계가 합리적이라고 '볼만한 아무런 입증을 발견할 수 없으므로'라는 증명 부족의 평가에 달려 있다. 이를 전제로 받으면 결론을 되풀이한다. 같은 판시를 한 81누286, 83누163, 83누368도 각 사건의 증거에 대한 판단이고, 장부 미비만으로는 안 된다는 일반 법리 문장이 아니다.
-/

end I2

end VJK.PIT.Estimate.Cases.C81Nu48
