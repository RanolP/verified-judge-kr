import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2016-06-09 선고 2016도4927 (마약류관리에관한법률위반(향정))

원문: precedent-kr `형사/대법원/대법원_2016-06-09_2016도4927.md` (sha256 `f4922aabdec6e4fa…`).
문장 대장: `docs/confisc48/ledger/2016도4927.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2016Do4927

namespace I1

/-!
## 쟁점 2016도4927-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s8] 원문: "피고인으로부터 몰수된 필로폰의 가액을 추징할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "마약류 관리에 관한 법률 제67조 단서를 적용하여" -/
  f1 : w.basis = .drug67
  /-- [s8] 원문: "공소외인으로부터 압수된 위 필로폰 167.37g을 몰수하는 판결을 선고하였고, 위 판결이 확정된 사실" -/
  f2 : w.state = some .takenFromOther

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
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2016Do4927
