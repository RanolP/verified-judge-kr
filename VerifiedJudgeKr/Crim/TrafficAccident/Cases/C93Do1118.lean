import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1993-08-13 선고 93도1118 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1993-08-13_93도1118.md` (sha256 `d4d4171c0b50f447…`).
문장 대장: `docs/traffic3/ledger/93도1118.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C93Do1118

namespace I1

/-!
## 쟁점 93도1118-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s22] 원문: "형사소송법 제327조 제2호에 의하여 이 사건 공소를 기각한 것은 정당하며"

이 판결이 스스로 세운 법리로 증명함: ped_crossing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "피해자에 대한 관계에 있어서 횡단보도상의 보행자 보호의무가 있다고 할 수 없다" -/
  f1 : w.raised = some [.clause .crosswalk]
  /-- [s18] 원문: "이 사건 사고당시 피해자는 횡단보도상에 엎드려 있었으므로" -/
  f2 : w.pedOnCrosswalk = true
  /-- [s18] 원문: "이 사건 사고당시 피해자는 횡단보도상에 엎드려 있었으므로" -/
  f3 : w.pedMode = .lying
  /-- [s18] 원문: "이 사건 사고차량의 운전자인 피고인" -/
  f4 : w.accusedDrove = true
  /-- [s21] 원문: "같은 법 제4조 제2항 소정의 공제조합에 가입되어 있다는 이유로" -/
  f5 : ({ kind := .mutualAid } : Policy) ∈ w.policies

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "같은 법 제4조 제2항 소정의 공제조합에 가입되어 있다는 이유로" -/
  a1 : w.art4Policy ({ kind := .mutualAid } : Policy)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RaisedGroundsFail w := by
  refine ⟨[.clause .crosswalk], hf.f1, by simp, ?_⟩
  intro g hg hm
  simp at hg
  subst hg
  have h : PedProtected w := hm.2.1.1
  have h2 := h.2.2
  simp [hf.f3] at h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .crosswalk]
    pedOnCrosswalk := true
    pedMode := .lying
    policies := [{ kind := .mutualAid }]
    art4Policy := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C93Do1118
