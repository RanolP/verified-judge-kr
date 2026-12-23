import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2004-02-13 선고 2003도6905 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2004-02-13_2003도6905.md` (sha256 `2dee4d3510d0111f…`).
문장 대장: `docs/dui44/ledger/2003도6905.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2003Do6905

namespace I1

/-!
## 쟁점 2003도6905-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s8] 원문: "피고인에 대한 도로교통법위반의 범죄사실에 대하여 무죄를 선고한 것은 앞서 본 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 판결문은 원심이 호흡측정치를 배척하고 혈액검사 결과를 채택해 무죄를 선고한 것이 정당하다고만 한다. 혈액검사 수치, 법원이 인정한 운전 당시 농도, 기준치에 미달한다(또는 기준치 이상이라고 단정할 수 없다)는 판단 구절이 없고, 행위일·차종·운전 사실 구절도 없다. 어느 측정치를 믿을지의 증명력 판단을 원자 사실로 푸는 규칙도 없다.
-/

end I1

end VJK.Crim.DrunkDriving.Cases.C2003Do6905
