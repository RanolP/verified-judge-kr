import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2000-09-08 선고 2000도546 (향정신성의약품관리법위반)

원문: precedent-kr `형사/대법원/대법원_2000-09-08_2000도546.md` (sha256 `9494e8796007c42d…`).
문장 대장: `docs/confisc48/ledger/2000도546.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2000Do546

namespace I1

/-!
## 쟁점 2000도546-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s13] 원문: "히로뽕을 수수한 후 다시 이를 직접 투약한 히로뽕의 가액으로 별도로 금 320,000원(＝80,000원×4)을 더 추징한 것은"

**미증명** (vocab_gap): 추징의 근거가 구 향정신성의약품관리법 제47조 제1항이다. Basis에 이 조항이 없어 basis를 옮기지 못했다. 같은 마약류의 가액을 한 번만 추징하는 규칙은 basis = .drug67일 때에만 작동하므로 sameItemAgain = some true만으로는 추징할 수 없다는 결론이 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "모두 유죄로 인정하면서" -/
  f1 : w.crimeFact = some .convicted
  /-- [s12] 원문: "각 0.03g의 히로뽕은 범죄사실 제1의 파.항에서 피고인이 수수한 3.96g 중의 일부임을 알 수 있다" -/
  f2 : w.sameItemAgain = some true
  /-- [s13] 원문: "다시 이를 직접 투약한 히로뽕" -/
  f3 : w.state = some .gone

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    crimeFact := some .convicted
    sameItemAgain := some true
    state := some .gone }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2000Do546
