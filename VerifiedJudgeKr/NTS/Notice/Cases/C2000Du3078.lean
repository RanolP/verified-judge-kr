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
  /-- [s9] 원문: "이 사건 납세고지서(갑 제1호증)에는 과세되는 법인세 및 농특세" -/
  f1 : w.tax = some .agricultural

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "위 각 농특세의 세액 및 과세표준 등 그 세액의 산출근거를 도저히 알 수도 없으므로" -/
  a1 : .basis ∈ w.missing

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoCure w → Unlawful w := by
  intro h
  exact ⟨.basis, .core .basis (by decide) (fun _ hb => by simp [BasisOmissible, hf.f1] at hb), Or.inl ha.a1, h .basis⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .agricultural
    missing := [.basis] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C2000Du3078
