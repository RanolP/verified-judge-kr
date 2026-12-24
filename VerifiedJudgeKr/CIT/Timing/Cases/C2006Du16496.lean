import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2008-10-09 선고 2006두16496 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-10-09_2006두16496.md` (sha256 `9c5a3d8f70a8c555…`).
문장 대장: `docs/cit40/ledger/2006두16496.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2006Du16496

namespace I2

/-!
## 쟁점 2006두16496-2 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s21] 원문: "원고 회사의 1997 사업연도 손금에 해당한다고 판단한 것은 관계 법령 및 위 법리에 따른 것으로 정당하다"

**미증명** (no_facts): 1997 사업연도의 기간이 판결문에 없다('1997년도 판매'만 있다). 처분의 방향을 직접 말하는 문장도 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고 회사의 위탁매매인으로서 원고 회사의 골프장 회원권을 판매하되" -/
  f1 : w.item = .consign
  /-- [s20] 원문: "1997년도에 골프장 회원권을 판매하고" -/
  f2 : ∃ d, w.consignSold = some d ∧ 19970101 ≤ d ∧ d ≤ 19971231

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ d, Ref w d ∧ 19970101 ≤ d ∧ d ≤ 19971231 := by
  obtain ⟨d, hd, hy⟩ := hf.f2
  exact ⟨d, Ref.consign d hf.f1 hd, hy⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .consign
    consignSold := some 19970101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C2006Du16496
