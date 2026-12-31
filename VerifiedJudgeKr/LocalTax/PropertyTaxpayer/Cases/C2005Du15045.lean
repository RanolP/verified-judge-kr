import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2006-03-23 선고 2005두15045 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-03-23_2005두15045.md` (sha256 `f3c48cfecff71232…`).
문장 대장: `docs/prop107/ledger/2005두15045.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2005Du15045

namespace I1

/-!
## 쟁점 2005두15045-1 — 보정용

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s12] 원문: "원고는 이 사건 건물에 대한 ‘사실상의 소유자’라고 봄이 상당하며"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "납세기준일인 2003. 6. 1." -/
  f1 : w.taxDate = 20030601
  /-- [s12] 원문: "원고가 소외 1 회사와 사이에 이 사건 건물에 관하여 무상양여계약을 체결하는 한편" -/
  f2 : w.holding = some .donee
  /-- [s8] 원문: "원고는 1999. 1. 25. 소외 1 회사와 사이에 이 사건 토지상에 있는 이 사건 건물에 대한 무상양여계약서를 작성하고" -/
  f3 : w.giftContractDate = some 19990125

theorem holding (w : World) (hf : Findings w) : Liable w := by
  refine Or.inl ⟨Or.inl ?_, .donee hf.f2 19990125 hf.f3 ?_ (Or.inl (by decide))⟩
  · rw [hf.f1]; decide
  · rw [hf.f1]; decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20030601
    holding := some .donee
    giftContractDate := some 19990125 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C2005Du15045
