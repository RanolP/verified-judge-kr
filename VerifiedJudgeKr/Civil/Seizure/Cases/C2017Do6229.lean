import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2017-08-18 선고 2017도6229 (강제집행면탈)

원문: precedent-kr `형사/대법원/대법원_2017-08-18_2017도6229.md` (sha256 `ca4b9c848a783333…`).
문장 대장: `docs/seiz246/ledger/2017도6229.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2017Do6229

namespace I1

/-!
## 쟁점 2017도6229-1 — 검증용(사후 검증)

법원의 결론: 채권 전부가 압류금지채권이다
[s11] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 순환: special 조항에 필요한 banInForce = some true의 구절은 "같은 법 제88조 제2항에 의하여 압류가 금지되는 채권"뿐이고, 이것은 압류금지채권이라는 결론과 같은 말이다. kind = publicPension도 다른 법률이 압류를 금지한 급여라는 뜻이라 함께 옮기지 않았다. 판결이 실제로 다룬 쟁점, 곧 예금계좌에 입금되기 전까지는 압류금지가 이어지고 수령계좌를 바꾸어도 강제집행면탈이 아니라는 법리(s9)는 규칙에 없다.
-/

end I1

end VJK.Civil.Seizure.Cases.C2017Do6229
