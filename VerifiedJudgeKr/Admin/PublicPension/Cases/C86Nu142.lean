import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 1986-07-22 선고 86누142 (퇴직급여심사청구취소등처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1986-07-22_86누142.md` (sha256 `0e8719f2af69502e…`).
문장 대장: `docs/opens65/ledger/86누142.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C86Nu142

namespace I1

/-!
## 쟁점 86누142-1 — 보정용

법원의 결론: 문제된 기간 전부가 재직기간에 합산·산입된다
[s24] 원문: "같은 제1항 소정의 재직기간에 당연히 합산될 기간에 해당한다고 판단하였음은 정당하고"

**미증명** (no_facts): 산입 규정이 적용되는 1983. 1. 1. 뒤의 퇴직인지(퇴직일), 공단이 산입 여부를 판단한 날, 그 복무기간이 종전 재직기간에 이미 산입되지 않았다는 사실을 말하는 구절이 없다. 선고일에서 미루어 짐작해 넣지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "지원에 의하지 아니하고 이등 중사 이상의 계급으로 진급하여 복무한 기간이고" -/
  f1 : w.service = some .conscript
  /-- [s22] 원문: "1954.5.1부터 1956.9.10까지" -/
  f2 : w.periodFrom = some 19540501
  /-- [s22] 원문: "1954.5.1부터 1956.9.10까지" -/
  f3 : w.periodTo = some 19560910
  /-- [s22] 원문: "신청을 하지 못한 것은 본인의 의사가 이를 원하지 아니하였기 때문이 아니라" -/
  f4 : w.optedOut = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .conscript
    periodFrom := some 19540501
    periodTo := some 19560910
    optedOut := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C86Nu142
