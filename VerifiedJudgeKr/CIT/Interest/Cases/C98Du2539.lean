import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1998-08-21 선고 98두2539 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-08-21_98두2539.md` (sha256 `769420525850e474…`).
문장 대장: `docs/cit28/ledger/98두2539.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C98Du2539

namespace I1

/-!
## 쟁점 98두2539-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s14] 원문: "임대 전용 부동산에 관한 법리를 오해하였거나 채증법칙을 위배하여"

이 판결이 스스로 세운 법리로 증명함: per_building
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "나머지 부분과는 브록 담으로 경계가 지워져 있고" -/
  f1 : w.sameBoundary = some false
  /-- [s12] 원문: "기숙사 건물은 이를 전혀 임대한 바 없음을 알 수 있다" -/
  f2 : w.letKind = some .notProvided

theorem holding (w : World) (hf : Findings w) : JudgedPerBuilding w ∧ ¬ HeavyDebtLeaseOnly w := by
  refine ⟨Or.inr (Or.inl hf.f1), ?_⟩
  intro h
  have h1 := h.2.2.1
  simp [LetOut, hf.f2] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sameBoundary := some false
    letKind := some .notProvided }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98두2539-2 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s13] 원문: "임대 전용 부동산에 해당하는 부분은 실제로 임대에 제공된 공장 및 창고 건물에 한한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "공장 및 창고 건물은 원고가 공장을 이전한 후 모두 임대에 제공하거나" -/
  f1 : w.letKind = some .paid
  /-- [s12] 원문: "공장 및 창고 건물은 원고가 공장을 이전한 후 모두 임대에 제공하거나 일시 빈 공간으로 남겨져 있었으나" -/
  f2 : w.directUseArea = some 0
  /-- [s11] 원문: "차입금이 자기자본의 2배를 초과하는 법인인 원고" -/
  f3 : w.debtOverTwiceEquity = some true
  /-- [m1] 원문: "구 법인세법(1994. 12. 22. 법률 제4804호로 개정되기 전의 것) 제18조의3 제2항 제3호" -/
  f4 : w.lawBefore = some 4804

theorem holding (w : World) (hf : Findings w) : w.leaseMain ≠ some true → HeavyDebtLeaseOnly w := by
  intro hm
  exact ⟨Or.inr ⟨4804, hf.f4, by decide, by decide⟩, hf.f3, Or.inl hf.f1, ⟨0, hf.f2, Or.inl rfl⟩, fun h => absurd h hm⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    letKind := some .paid
    directUseArea := some 0
    debtOverTwiceEquity := some true
    lawBefore := some 4804 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Interest.Cases.C98Du2539
