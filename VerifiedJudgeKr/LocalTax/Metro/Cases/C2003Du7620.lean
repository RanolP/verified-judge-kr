import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2006-04-27 선고 2003두7620 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-04-27_2003두7620.md` (sha256 `dfc2af67a61dbb79…`).
문장 대장: `docs/metro13/ledger/2003두7620.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2003Du7620

namespace I1

/-!
## 쟁점 2003두7620-1 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s9] 원문: "그 중과대상은 이 사건 토지의 등기 중 일산지점이 관계되는 부분에 한정된다고 판단하였는바, 원심의 이러한 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: registration_moment, related_after
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1998. 12. 31. 법률 제5615호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 5615
  /-- [m1] 원문: "구 지방세법 시행령(2000. 12. 29. 대통령령 제17052호로 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 17052
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s9] 원문: "법 제138조 제1항 제3호, 시행령 제102조 제2항의 입법 취지 및 법리를 오해한 위법" -/
  f4 : w.basis = .metroCorp
  /-- [s12] 원문: "이 사건 토지의 등기는 그 등기가 경료된 1996. 8. 10. 이미 등록세 중과세 요건이 충족되었으므로" -/
  f5 : w.tax = .registration
  /-- [s12] 원문: "이 사건 토지의 등기는 그 등기가 경료된 1996. 8. 10. 이미 등록세 중과세 요건이 충족되었으므로" -/
  f6 : w.regDate = some 19960810
  /-- [s9] 원문: "일산지점을 기준으로 할 경우에는" -/
  f7 : w.eventKind = .branch

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고 법인이 지점 설치 이후 5년 이내에 취득하는 부동산등기로서" -/
  a1 : Within5y w
  /-- [s9] 원문: "이 사건 토지는 원고 법인(본점)과 일산지점 모두에 관계되어 취득한 것이므로" -/
  a2 : w.related

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Scope w := by
  refine Or.inl (Or.inr (Or.inl ⟨⟨hf.f4, hf.f5⟩, ⟨?_, Or.inl ⟨19960810, ?_, by decide⟩⟩, ha.a1, ha.a2⟩))
  · simp [decreeHas, hf.f2]
  · simp [taxDate, hf.f5, hf.f6]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5615
    decreeBefore := some 17052
    regDate := some 19960810
    eventKind := .branch
    eventDate := some 19950101
    acqDate := some 19960801
    related := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨⟨19950101, 19960801, rfl, rfl, by decide, by decide⟩, trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003두7620-2 — 보정용

법원의 결론: 중과하지 않는다
[s9] 원문: "원고 법인(본점)을 기준으로 할 경우에는 법인 설립 이후 5년이 경과하여 취득하는 부동산등기로서 중과세 대상에서 제외될 것"

이 판결이 스스로 세운 법리로 증명함: registration_moment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1998. 12. 31. 법률 제5615호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 5615
  /-- [m1] 원문: "구 지방세법 시행령(2000. 12. 29. 대통령령 제17052호로 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 17052
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s9] 원문: "법 제138조 제1항 제3호, 시행령 제102조 제2항의 입법 취지 및 법리를 오해한 위법" -/
  f4 : w.basis = .metroCorp
  /-- [s12] 원문: "이 사건 토지의 등기는 그 등기가 경료된 1996. 8. 10. 이미 등록세 중과세 요건이 충족되었으므로" -/
  f5 : w.tax = .registration
  /-- [s12] 원문: "이 사건 토지의 등기는 그 등기가 경료된 1996. 8. 10. 이미 등록세 중과세 요건이 충족되었으므로" -/
  f6 : w.regDate = some 19960810
  /-- [s9] 원문: "원고 법인(본점)을 기준으로 할 경우에는" -/
  f7 : w.eventKind = .establishment

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "법인 설립 이후 5년이 경과하여 취득하는 부동산등기로서" -/
  a1 : Over5y w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Heavy w := by
  apply not_heavy_of_not_scope w hf.f4
  apply not_scope_of_over w ha.a1
  refine on_not_off ⟨?_, Or.inl ⟨19960810, ?_, by decide⟩⟩ hf.f3
  · simp [decreeHas, hf.f2]
  · simp [taxDate, hf.f5, hf.f6]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5615
    decreeBefore := some 17052
    regDate := some 19960810
    eventDate := some 19900101
    acqDate := some 19960801 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨⟨19900101, 19960801, rfl, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Metro.Cases.C2003Du7620
