import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1998-02-27 선고 96누17011 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-02-27_96누17011.md` (sha256 `d6260360aa20fc10…`).
문장 대장: `docs/cit28/ledger/96누17011.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C96Nu17011

namespace I1

/-!
## 쟁점 96누17011-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s10] 원문: "이 사건 처분이 적법하다고 한 원심 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: book_value_income
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이익잉여금의 자본 전입에 따른 무상주를 취득하여" -/
  f1 : w.taxedBonusShare = true
  /-- [s10] 원문: "무상주를 취득하여 보유중인 원고" -/
  f2 : w.sharesHeld = true
  /-- [m1] 원문: "구 법인세법시행령(1993. 12. 31. 대통령령 제14080호로 개정되기 전의 것) 제43조의2" -/
  f3 : w.decreeBefore = some 14080

theorem holding (w : World) (hf : Findings w) : CountedShare w := by
  exact ⟨Or.inl hf.f2, Or.inr ⟨hf.f1, Or.inr ⟨14080, hf.f3, by decide, by decide⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxedBonusShare := true
    sharesHeld := true
    decreeBefore := some 14080 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C96Nu17011
