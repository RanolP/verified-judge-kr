import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1987-10-13 선고 87누118 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-10-13_87누118.md` (sha256 `1699b134ea887096…`).
문장 대장: `docs/gift45/ledger/87누118.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C87Nu118

namespace I1

/-!
## 쟁점 87누118-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s15] 원문: "상속세법 제32조의2 제1항에 규정된 재산이라고 할 수 없는 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s14] 원문: "타인명의로 당첨된 아파트당첨권" -/
  f2 : w.asset = .contractualClaim
  /-- [s9] 원문: "원고명의로 원심설시 삼익아파트 1동을 당첨받아 같은달 25 주식회사 삼익주택과 분양계약을 체결" -/
  f3 : w.record = .contractualList
  /-- [s9] 원문: "1983. 원고명의로 액면 금 4,000,000원의 주택청약예금에 가입하여 같은 해 11. 원고명의로 원심설시 삼익아파트 1동을 당첨받아 같은달 25 주식회사 삼익주택과 분양계약을 체결" -/
  f4 : w.regDate = some 19831125
  /-- [s9] 원문: "같은 해 11.20 분양계약자 명의를 원고로부터 그의 명의로 변경하고" -/
  f5 : w.returnKind = .assetToTrustor

theorem holding (w : World) (hf : Findings w) : ¬ Deemed w := by
  have _ := hf.f3
  have _ := hf.f5
  apply not_deemed_of_not_target
  · simp [Target, hf.f2]
  · simp [Lacks, hf.f1, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .contractualClaim
    record := .contractualList
    regDate := some 19831125
    returnKind := .assetToTrustor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C87Nu118
