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

**미증명** (no_facts): 대리인 발행에 대리관계 표시가 필요하다는 법리는 규칙에 있다. 그러나 법원은 대리인으로 기재되어 있음을 인정할 증거가 없다고만 했고(s11), 적용 항과 공모가 없다는 점의 구절도 없다.
-/

end I1

end VJK.Crim.BadCheck.Cases.C80Do1603
