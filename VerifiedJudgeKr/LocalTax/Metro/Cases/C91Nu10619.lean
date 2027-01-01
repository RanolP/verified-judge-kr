import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1992-05-12 선고 91누10619 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-05-12_91누10619.md` (sha256 `8d437d7c13a8c485…`).
원심: 부산고등법원 1991-09-06 선고 91구940, precedent-kr `세무/하급심/부산고등법원_1991-09-06_91구940.md` (sha256 `39f85d043987e2eb…`).
문장 대장: `docs/metro13/ledger/91누10619.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C91Nu10619

namespace I1

/-!
## 쟁점 91누10619-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s33] 원문: "원심이 판시한 대도시 내에서의 지점등 설치에 따른 부동산등기에 대한 중과세율에 의한 등록세의 과세요건에 관한 판시는 위에서 본 바와 같이 정당하다"

**미증명** (no_facts): 하급심(a9)으로 소재지(부산)는 채워 TriggerMet·PropOk까지 끌어냈다. 이 부동산을 지점 설치와 관계되어 취득했다는 판단(related) 구절은 대법원·원심 어디에도 없어 BeforeScope, 따라서 Scope와 Heavy에 이르지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (13개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "지방세법 제138조 제1항 제3호 소정의 중과세율을 적용하여 산출한 세액에서 일반세율에 의하여 자진납부한 세액을 공제한 나머지 등록세 및 방위세를 자진납부한 사실" -/
  f1 : w.basis = .metroCorp
  /-- [s32] 원문: "지방세법 제138조 제1항 제3호 소정의 중과세율을 적용하여 산출한 세액에서 일반세율에 의하여 자진납부한 세액을 공제한 나머지 등록세 및 방위세를 자진납부한 사실" -/
  f2 : w.tax = .registration
  /-- [s31] 원문: "위 부동산을 지점 소재지로 한 원고 은행 부전동지점의 설립등기를 하고서" -/
  f3 : w.eventKind = .branch
  /-- [s31] 원문: "원고가 1990.3.8. 원판시 기재 대지와 지상건물을 취득하여 그 소유권이전등기를 경료하면서" -/
  f4 : w.acqDate = some 19900308
  /-- [s31] 원문: "원고가 1990.3.8. 원판시 기재 대지와 지상건물을 취득하여 그 소유권이전등기를 경료하면서" -/
  f5 : w.regDate = some 19900308
  /-- [s31] 원문: "같은 해 6.14. 인적, 물적시설을 갖추어영업을 개시하면서 사업자등록을 하는 한편" -/
  f6 : w.eventDate = some 19900614
  /-- [s31] 원문: "같은 해 6.14. 인적, 물적시설을 갖추어영업을 개시하면서 사업자등록을 하는 한편" -/
  f7 : w.branchRegistered = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.decreeAsOf = none
  /-- [원심 부산고등법원 1991-09-06 선고 91구940 · a9] 원문: "원고가 1990. 3. 8. 부산 부산진구 부전동 266의 1 대 252.9평방미터 및 그 지상 건물 연건축면적 1886.71평방미터를 43억원에 취득하여 그 소유권이전등기를 하면서 당일 피고에게 일반세율에 의한 등록세 129,000,000원 및 방위세 25,800,000원을 자진신고납부한 사실, 그 후 원고는 같은 해 6. 11. 위 부동산을 지점 소재지로 한 원고 은행 부전동지점 설립등기를 한"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f11 : w.propPlace = some .busan ∧ w.eventPlace = some .busan
  /-- [판결문 전체] 해당 표기가 없다. -/
  f12 : w.branchIsMovedHq = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f13 : w.branchMoved = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "인적, 물적시설을 갖추어영업을 개시하면서" -/
  a1 : Substance w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TriggerMet w ∧ PropOk w ∧ BranchOk w ∧ BeforeEvent w ∧ OldRegime w ∧ OffB w 21498 20090521 ∧ OnB w 11399 19840406 := by
  have hm : InMetro w .busan := ⟨(fun h => by have h2 := h.2; rw [hf.f2] at h2; cases h2),
    Or.inr ⟨19900308, by simp [taxDate, hf.f2, hf.f5], by decide⟩⟩
  refine ⟨?_, ⟨.busan, hf.f11.1, hm, fun h => by have h3 := h.1; rw [hf.f3] at h3; cases h3⟩, ?_⟩
  · simp only [TriggerMet, hf.f3]
    exact ⟨⟨.busan, hf.f11.2, hm⟩, ⟨ha.a1, Or.inl hf.f7⟩, by simp [MovedHqNotBranch, hf.f12], by simp [MovedBranchNotNew, hf.f13]⟩
  refine ⟨⟨ha.a1, Or.inl hf.f7⟩, ⟨19900614, 19900308, hf.f6, hf.f4, by decide⟩, ⟨hf.f1, hf.f2⟩, ?_, ?_⟩
  · exact Or.inr ⟨⟨19900308, by simp [taxDate, hf.f2, hf.f5], by decide⟩, 19900614, hf.f6, by decide⟩
  · exact Or.inl ⟨by simp [decreeHas, hf.f8], Or.inl ⟨19900308, by simp [taxDate, hf.f2, hf.f5], by decide⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    acqDate := some 19900308
    regDate := some 19900308
    eventDate := some 19900614
    branchRegistered := some true
    branchSubstance := True
    propPlace := some .busan
    eventPlace := some .busan }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C91Nu10619
