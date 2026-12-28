import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 1989-05-04 선고 89노583 (특정범죄가중처벌등에관한법률위반(조세)등)

원문: precedent-kr `형사/하급심/서울고등법원_1989-05-04_89노583.md` (sha256 `cdb51d954208384e…`).
문장 대장: `docs/agg3/ledger/89노583.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C89No583

namespace I1

/-!
## 쟁점 89노583-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s38] 원문: "판시 1의 나. 조세포탈의 점은 포괄하여 특정범죄가중처벌등에관한법률(이하 특가법이라 줄여 쓴다) 제8조 제1항 제1호"

**미증명** (rule_gap): 순환: 이 법원이 직권으로 고친 점이 포탈세액에 가산세를 넣는지인데, 규칙에 가산세를 빼는 법리가 없어 재료(원심 인정액과 그 안의 가산세)에서 액수를 끌어낼 수 없고, 고친 액수를 사실로 받으면 직권판단의 결과를 전제로 받는 것이 된다. 또 이 판결은 스스로 판결한 사실심인데 원심(제1심) 선고일이 적혀 있지 않아 lowerOn이 비고, 그러면 뒤의 1990. 12. 31. 개정 때문에 Applies가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "판시 1의 나. 조세포탈의 점은 포괄하여 특정범죄가중처벌등에관한법률(이하 특가법이라 줄여 쓴다) 제8조 제1항 제1호" -/
  f1 : w.law = .tax
  /-- [s25] 원문: "양도소득세와 방위세를 포탈한 사실" -/
  f2 : w.base = some .taxEvasion
  /-- [s42] 원문: "1987.3.31. 당해 세목의 과세표준을 정부가 결정 또는 조사결정을 할 수 없게 하여 그 무렵 위 세금의 납부기한을 경과하게 함으로써" -/
  f3 : w.endedOn = some 19870331
  /-- [s42] 원문: "1987.3.31. 당해 세목의 과세표준을 정부가 결정 또는 조사결정을 할 수 없게 하여 그 무렵 위 세금의 납부기한을 경과하게 함으로써" -/
  f4 : w.year = some 1987

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "조세를 포탈한 경우에 해당할 뿐만 아니라 이에 대한 범의도 있었다고 보아야 할 것이고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ ∃ e, w.endedOn = some e ∧ ∀ a : Won, 50000000 ≤ a → lightest w.law e e a = some ⟨1, 50000000, 2, 5⟩ := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], 19870331, hf.f3, ?_⟩
  intro a h
  rw [hf.f1]
  simp [lightest, versionAt, versions, Version.bracket, weight, List.filter, List.find?, h]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    endedOn := some 19870331
    year := some 1987
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 89노583-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s39] 원문: "판시 2의 나. 조세포탈의 점은 포괄하여 특가법 제8조 제1항 제1호"

**미증명** (rule_gap): 순환: 이 법원이 직권으로 고친 점이 포탈세액에 가산세를 넣는지인데, 규칙에 가산세를 빼는 법리가 없어 재료(원심 인정액과 그 안의 가산세)에서 액수를 끌어낼 수 없고, 고친 액수를 사실로 받으면 직권판단의 결과를 전제로 받는 것이 된다. 또 이 판결은 스스로 판결한 사실심인데 원심(제1심) 선고일이 적혀 있지 않아 lowerOn이 비고, 그러면 뒤의 1990. 12. 31. 개정 때문에 Applies가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s39] 원문: "판시 2의 나. 조세포탈의 점은 포괄하여 특가법 제8조 제1항 제1호" -/
  f1 : w.law = .tax
  /-- [s31] 원문: "양도소득세와 방위세를 포탈한 사실" -/
  f2 : w.base = some .taxEvasion
  /-- [s43] 원문: "1987.6.26. 당해 세목의 과세표준을 정부가 결정 또는 조사결정을 할 수 없게 하여 그 무렵 위 세금의 납부기한을 경과하게 함으로써" -/
  f3 : w.endedOn = some 19870626
  /-- [s43] 원문: "1987.6.26. 당해 세목의 과세표준을 정부가 결정 또는 조사결정을 할 수 없게 하여 그 무렵 위 세금의 납부기한을 경과하게 함으로써" -/
  f4 : w.year = some 1987

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "사기 기타 부정한 행위로 조세를 포탈한 경우에 해당한다고 할 것이므로" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ ∃ e, w.endedOn = some e ∧ ∀ a : Won, 50000000 ≤ a → lightest w.law e e a = some ⟨1, 50000000, 2, 5⟩ := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], 19870626, hf.f3, ?_⟩
  intro a h
  rw [hf.f1]
  simp [lightest, versionAt, versions, Version.bracket, weight, List.filter, List.find?, h]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    endedOn := some 19870626
    year := some 1987
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C89No583
