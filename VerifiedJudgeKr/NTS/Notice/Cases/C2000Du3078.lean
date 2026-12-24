import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2002-10-25 선고 2000두3078 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-10-25_2000두3078.md` (sha256 `e8b673acb87e5960…`).
문장 대장: `docs/ntc9/ledger/2000두3078.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2000Du3078

namespace I1

/-!
## 쟁점 2000두3078-1 — 보정용

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s10] 원문: "필요한 사항의 기재가 누락된 납세고지서에 의한 과세처분으로서 위법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "과세단위가 별개인 위 각 농특세의 과세표준 및 과세단위별 산출세액과 그 합산내역이 기재되어 있지 아니하고" -/
  f2 : .separation ∈ w.missing

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "그 과세단위가 2가지이므로" -/
  a1 : w.combined = some 2

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Defective w := by
  exact ⟨.separation, .separate 2 ha.a1 (by omega), hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    combined := some 2
    missing := [.separation] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C2000Du3078
