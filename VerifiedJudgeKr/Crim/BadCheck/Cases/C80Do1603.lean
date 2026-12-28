import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1981-07-28 선고 80도1603 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1981-07-28_80도1603.md` (sha256 `08da46bac28c5c71…`).
문장 대장: `docs/badcheck2/ledger/80도1603.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C80Do1603

namespace I1

/-!
## 쟁점 80도1603-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s11] 원문: "증거가 없다 하여 무죄를 선고하였는바, 이는 정당하고"

**미증명** (rule_gap): 대리인에 의한 발행은 수표에 본인 표시, 대리관계 표시, 대리인의 기명날인이 모두 적힌 경우라는 법리(s9)가 규칙에 없다. World에도 대리관계 표시를 적을 필드가 없어 role이 principal이 아니라는 점을 끌어낼 수 없고, role을 결론에 맞춰 고르면 순환이다.
-/

end I1

end VJK.Crim.BadCheck.Cases.C80Do1603
