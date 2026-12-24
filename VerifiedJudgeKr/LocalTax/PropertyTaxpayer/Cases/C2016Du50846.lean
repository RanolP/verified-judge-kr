import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2019-10-31 선고 2016두50846 (재산세등부과처분취소청구)

원문: precedent-kr `세무/대법원/대법원_2019-10-31_2016두50846.md` (sha256 `1cb9b97444cf3e46…`).
문장 대장: `docs/prop107/ledger/2016두50846.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2016Du50846

namespace I1

/-!
## 쟁점 2016두50846-1 — 검증용(사후 검증)

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s36] 원문: "신탁관계가"

**미증명** (rule_gap): 판결은 원고 앞 소유권이전등기가 없어 원고와 조합원 사이에 신탁관계가 없다고만 했고(합산 단위 다툼), 원고가 어떤 갈래로 납세의무자인지는 원심의 "실질적 위탁자"에 기댄다. 실질적 위탁자를 납세의무자로 하는 규칙이 조문에도 판결문 일반 법리에도 없다.
-/

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C2016Du50846
