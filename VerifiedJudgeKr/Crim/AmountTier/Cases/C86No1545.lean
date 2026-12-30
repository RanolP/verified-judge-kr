import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대구고등법원 1987-01-14 선고 86노1545 (특정경제범죄가중처벌등에관한법률위반(인정된죄명:업무상배임등)등피고사건)

원문: precedent-kr `형사/하급심/대구고등법원_1987-01-14_86노1545.md` (sha256 `43befd998cb13b06…`).
문장 대장: `docs/agg3/ledger/86노1545.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C86No1545

namespace I1

/-!
## 쟁점 86노1545-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s36] 원문: "특경법 제3조 제1항 제3호"

**미증명** (no_facts): 상습사기의 이득액과 범행일이 판결문에 없다(원심판결 인용, 별지 없음). 액수를 말하는 구절은 '10억 원이상인 범죄행위가 없는'(s66)뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "특경법 제3조 제1항 제3호" -/
  f1 : w.law = .property
  /-- [s35] 원문: "상습사기의 점" -/
  f2 : w.base = some .habitual

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "범죄일람표 제1,2)을 충분히 인정할 수 있고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ Merged w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .habitual
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 86노1545-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s40] 원문: "특경법 제3조 제1항 제3호"

**미증명** (no_facts): 이 판결이 사실심의 마지막 판결이라 원심 선고일(lowerOn)이 없고 이 판결의 선고일도 문장에 없다. 1990. 12. 31. 개정법이 이 액수에 더 가벼워서, 재판이 그 전에 끝났다는 사실 없이는 적용할 시행본(Applies)이 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "특경법 제3조 제1항 제3호" -/
  f1 : w.law = .property
  /-- [s39] 원문: "판시 1의 라의 (2)의 업무상횡령의 점" -/
  f2 : w.base = some .embezzlement
  /-- [s33] 원문: "업무상 보관하고 있던 금 1억 원을 대출금 명목으로 인출하여서는" -/
  f3 : w.acts = [⟨.cash 100000000, .self, none, none, none⟩]
  /-- [s33] 원문: "금 1억 원을 대출금 명목으로 인출하여서는 이를 위 공소외인에게 전달하지 아니하고, 그 시경 자신의 용도에 소비하여 이를 횡령하고" -/
  f4 : w.exhaustive = true
  /-- [s33] 원문: "금 1억 원을 대출금 명목으로 인출하여서는 이를 위 공소외인에게 전달하지 아니하고, 그 시경 자신의 용도에 소비하여 이를 횡령하고" -/
  f5 : w.multi = some false
  /-- [s31] 원문: "1985.4.15. 별지 범죄일람표 4의 2기재와 같이" -/
  f6 : w.endedOn = some 19850415
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.lowerOn = none
  /-- [s33] 원문: "위 은행을 위하여 업무상 보관하고 있던 금 1억 원" -/
  f8 : w.victimsDiffer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s39] 원문: "판시 1의 라의 (2)의 업무상횡령의 점은" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ AmountIs w 100000000 ∧ ∃ e b, w.endedOn = some e ∧ lightest w.law e e 100000000 = some b ∧ b.num = 3 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], ⟨hf.f4, ?_⟩, 19850415, ?_⟩
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, by rw [hf.f8]; intro _ h; cases h⟩, Or.inr (Or.inl hf.f5), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · rw [hf.f1]
    exact ⟨_, hf.f6, rfl, rfl⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    acts := [⟨.cash 100000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    endedOn := some 19850415
    baseCrime := True
    victimsDiffer := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 86노1545-3 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s44] 원문: "그 나머지 업무상횡령의 점들은 각"

**미증명** (no_facts): 첫 행위의 액수(5,000,000원, 3,000,000원)만 있고 행위별 액수나 합계가 없다(별지 없음). 각 이득액이 기준액에 못 미친다는 구절도 없다. 죄마다 따로 계산한다는 점(죄수)은 직권판단의 대상이라 평가로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s64] 원문: "특경법 제3조" -/
  f1 : w.law = .property
  /-- [s44] 원문: "나머지 업무상횡령의 점들" -/
  f2 : w.base = some .embezzlement
  /-- [s44] 원문: "그 나머지 업무상횡령의 점들은 각" -/
  f3 : w.multi = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    multi := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

end VJK.Crim.AmountTier.Cases.C86No1545
