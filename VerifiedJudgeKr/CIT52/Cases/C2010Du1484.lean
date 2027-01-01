import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2010-05-27 선고 2010두1484 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-05-27_2010두1484.md` (sha256 `7ec49fb75c653453…`).
원심: 서울고등법원 2009-12-15 선고 2009누18617, precedent-kr `세무/하급심/서울고등법원_2009-12-15_2009누18617.md` (sha256 `ee1ef44a82ad3691…`).
제1심: 서울행정법원 2009-05-29 선고 2009구합7134, precedent-kr `세무/하급심/서울행정법원_2009-05-29_2009구합7134.md` (sha256 `8ea7f35b363770c5…`).
문장 대장: `docs/cit52/ledger/2010두1484.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2010Du1484

namespace I2

/-!
## 쟁점 2010두1484-2 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s18] 원문: "원고 회사의 위 각 주식매입선택권 부여가 부당행위계산 부인의 대상이 되지 않는다고 판단한 결론에 있어서는 정당하므로"

이 판결이 스스로 세운 법리로 증명함: deal_time
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 법인세법 시행령(2009. 2. 4. 대통령령 제21302호로 개정되기 전의 것) 제88조 제1항 제3호" -/
  f2 : w.decreeBefore = some 21302
  /-- [s16] 원문: "기존에 취득하여 놓은 자기주식 10,000주, 20,000주를 각각 교부한 사실" -/
  f3 : w.form = .transfer
  /-- [s16] 원문: "이 사건 계약에서 행사가격을 주당 6,300원으로 정한 사실" -/
  f4 : w.price = 6300
  /-- [s16] 원문: "소외 1, 소외 2를 비롯한 임직원들에게 주식매입선택권을 부여한 사실" -/
  f5 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "평가한 원고 회사 주식의 시가가 6,238원이었으므로" -/
  a1 : Market w 6238 ∧ ∀ m, Market w m → m = 6238

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  apply not_denied_of_not_type
  simp only [TypeMet, hf.f3]
  rintro ⟨m, hm, hlt, -⟩
  have h := ha.a1.2 m hm
  have hp := hf.f4
  omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 21302
    form := .transfer
    price := 6300
    tiesFromTaxpayer := [.officerOrEmployee]
    comparables := [{ amount := 6238 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, by simp [model, World.base]⟩, ⟨.comparable { amount := 6238 } ⟨by simp [model], rfl, trivial⟩, ?_⟩⟩
  intro m hm
  cases hm <;> simp_all [model, World.base, ComparableOk]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2010Du1484
