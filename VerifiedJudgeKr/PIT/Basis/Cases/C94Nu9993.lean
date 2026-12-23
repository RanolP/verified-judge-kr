import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1995-04-07 선고 94누9993 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-04-07_94누9993.md` (sha256 `a6785cecbcddea20…`).
문장 대장: `docs/pit96/ledger/94누9993.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C94Nu9993

namespace I1

/-!
## 쟁점 94누9993-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "같은 취지의 원심판단은 옳고, 그와 다른 견해에서 원심을 비난하는 주장은 받아들일 수 없다"

**미증명** (no_facts): 법원은 거래계약 예정신고 때 양도예정금액을 낮게 허위신고하는 것이 구 시행령 제170조 제4항 제2호 (마)목의 관계 법령 위반에 해당하고 그 규정이 무효가 아니라는 원심 판단을 옳다고 했다. 그러나 판결문에는 (1) 원고들이 실제로 그런 허위신고를 했다는 인정사실 구절이 없고(s9는 일반론이고 s10은 '같은 취지의 원심판단'이라고만 한다), (2) 이 사건 토지가 국세청장이 정한 일정규모 이상(w.largeScale)이라는 구절이 없으며('대규모로 매입'은 그 기준을 말하는 것이 아니다), (3) 피고가 실지거래가액으로 과세했다는 처분 내용과 양쪽 실지거래가액의 금액도 없다. 그래서 DealKind w도 Lawful w도 증명하지 못한다. 시기(EraB w, 제12767호 이후)만 부분 증명했는데, 양도일이 없어 '제13194호로 개정되기 전의 것' 표기를 직전 판으로 읽는 근사에 기댄 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1990.12.31. 법률 제4281호로 개정되기 전의 것) 제23조 제4항 제1호 단서" -/
  f1 : w.lawBefore = some 4281
  /-- [m1] 원문: "구 소득세법시행령(1990.12.31. 대통령령 제13194호로 개정되기 전의 것) 제170조 제4항 제2호 (마)목" -/
  f2 : w.decreeBefore = some 13194
  /-- [s13] 원문: "이 사건 토지를 취득한 지 약 3년 6개월만에" -/
  f3 : w.asset = .realty
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.assessDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EraB w ∧ DecHas w 12767 19890801 := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f4, hf.f1], by simp [LawLacks, Lacks, hf.f4, hf.f1], Or.inl hf.f3⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f5, hf.f2]⟩
  exact ⟨hB, by simp [DecHas, Has, hf.f4, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4281
    decreeBefore := some 13194 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94누9993-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s13] 원문: "원심의 위 인정과 판단은 정당한 것으로 수긍이 되고 거기에 채증법칙 위배로 인한 사실오인이나 위 소득세법시행령 제170조 제4항 제2호 단서의 규정에 관한 법리오해의 위법이 있다고 볼 수 없다"

**미증명** (no_facts): 이 쟁점에서 법원이 판단한 것은 제2호 단서(투기성 없는 거래의 제외)가 적용되지 않는다는 점이고, 이는 허용 목표가 아닌 ¬ DealExcluded w에 해당한다. Lawful w에는 과세관청이 쓴 기준(w.assessed), 거래 유형(DealKind w: 규모 기준·관계 법령 위반), 양쪽 실지거래가액의 확인(Found w)이 더 필요한데 판결문에 그 인정사실·금액 구절이 없다(취득가액의 10배라고만 한다). 투기성 없는 거래로 제외되지 않는다는 점만 부분 증명했다(시기는 양도일이 없어 시행령 표기에 기댔다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1990.12.31. 법률 제4281호로 개정되기 전의 것) 제23조 제4항 제1호 단서" -/
  f1 : w.lawBefore = some 4281
  /-- [m1] 원문: "구 소득세법시행령(1990.12.31. 대통령령 제13194호로 개정되기 전의 것) 제170조 제4항 제2호 (마)목" -/
  f2 : w.decreeBefore = some 13194
  /-- [s13] 원문: "이 사건 토지를 취득한 지 약 3년 6개월만에" -/
  f3 : w.asset = .realty
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.assessDate = none
  /-- [s13] 원문: "원고들이 이 사건 토지일대를 1986.3.21. 취득한 후" -/
  f6 : w.acqDate = some 19860321

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 토지의 거래를 정상적인 경제행위로서 투기성이 없다고 볼 수 없다고 판단하였는바" -/
  a1 : ¬ w.nonSpeculative

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : EraB w ∧ ¬ DealExcluded w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f4, hf.f1], by simp [LawLacks, Lacks, hf.f4, hf.f1], Or.inl hf.f3⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f5, hf.f2]⟩
  exact ⟨hB, fun h => ha.a1 h.2.2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4281
    decreeBefore := some 13194
    acqDate := some 19860321 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C94Nu9993
