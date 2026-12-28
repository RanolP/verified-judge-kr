import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2009-06-11 선고 2009도2819 (마약류관리에관한법률위반(향정))

원문: precedent-kr `형사/대법원/대법원_2009-06-11_2009도2819.md` (sha256 `9ca1d17b115f611a…`).
문장 대장: `docs/confisc48/ledger/2009도2819.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2009Do2819

namespace I1

/-!
## 쟁점 2009도2819-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s19] 원문: "위 몰수 부분을 제외한 나머지 0.03g의 투약분에 대하여만 그 가액을 추징하여야 한다고 본 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: drug_taken_from_other
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "마약류 관리에 관한 법률 제67조" -/
  f1 : w.basis = .drug67
  /-- [s17] 원문: "피고인 1로부터 교부받아 소지하고 있다가 압수당한 필로폰 1.55g" -/
  f2 : w.state = some .takenFromOther
  /-- [s18] 원문: "을 몰수하는 이상" -/
  f3 : w.state = some .takenFromOther

theorem holding (w : World) (hf : Findings w) : ¬ Collectible w := by
  apply not_collectible_of_state
  simp [CannotConfiscate, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .drug67
    state := some .takenFromOther }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2009Do2819
