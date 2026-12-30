import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1992-10-23 선고 92도1983 (특정범죄가중처벌등에관한법률위반(사기),사기,업무상횡령,업무상배임)

원문: precedent-kr `형사/대법원/대법원_1992-10-23_92도1983.md` (sha256 `d8daaecf74baf497…`).
문장 대장: `docs/agg3/ledger/92도1983.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C92Do1983

namespace I1

/-!
## 쟁점 92도1983-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s15] 원문: "위와 같은 인정과 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 범행일도, 적용 법률이 '개정되기 전의 것'이라는 표기도 판결문에 없어 적용할 시행본(Applies)을 정할 수 없다. 이득액이 250억 원이라는 것까지는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항" -/
  f1 : w.law = .property
  /-- [s13] 원문: "위 사기범행" -/
  f2 : w.base = some .fraud
  /-- [s12] 원문: "금 250억원 상당의 당좌수표 2매와 약속어음 1매를 교부받아" -/
  f3 : w.acts = [⟨.note 25000000000, .self, none, none, none⟩]
  /-- [s12] 원문: "금 250억원 상당의 당좌수표 2매와 약속어음 1매를 교부받아 편취한 사실" -/
  f4 : w.exhaustive = true
  /-- [s12] 원문: "거짓말하여 금 250억원 상당의 당좌수표 2매와 약속어음 1매를 교부받아 편취한 사실" -/
  f5 : w.multi = some false
  /-- [s4] 원문: "1992.7.9. 선고" -/
  f6 : w.lowerOn = some 19920709
  /-- [s12] 원문: "피해자에게" -/
  f7 : w.victimsDiffer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "위와 같은 인정과 판단은 정당한 것으로 수긍이 가고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ AmountIs w 25000000000 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], hf.f4, ?_⟩
  simp only [hf.f1]
  exact ⟨Or.inl ⟨hf.f5, by rw [hf.f7]; intro _ h; cases h⟩, Or.inr (Or.inl hf.f5), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.note 25000000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    lowerOn := some 19920709
    baseCrime := True
    victimsDiffer := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C92Do1983
