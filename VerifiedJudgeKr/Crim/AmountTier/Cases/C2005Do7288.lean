import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2007-04-19 선고 2005도7288 (특정경제범죄가중처벌등에관한법률위반(사기))

원문: precedent-kr `형사/대법원/대법원_2007-04-19_2005도7288.md` (sha256 `d5e31449adbe2f77…`).
문장 대장: `docs/agg3/ledger/2005도7288.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2005Do7288

namespace I1

/-!
## 쟁점 2005도7288-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s15] 원문: "나머지 6억 2,600만 원을 그 가액이라고 보고 특경가법 제3조 제1항 제2호를 적용한 조치는 정당하고"

**미증명** (no_facts): 범행일(대지를 이전받은 날)을 말하는 구절이 판결문 어디에도 없어 적용할 시행본을 정할 수 없다. 또 피해자가 여럿("피해자들")이고 대지도 여럿("각 대지")인데 하나의 죄라고 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "특경가법 제3조 제1항 제2호를 적용한" -/
  f1 : w.law = .property
  /-- [m1] 원문: "형법 제347조" -/
  f2 : w.base = some .fraud
  /-- [s15] 원문: "이 사건 각 대지에 아무런 부담이 없는 상태에서의 시가는 16억 4,600만 원이고, 위 각 대지에 설정된 근저당권의 채권최고액은 10억 2,000만 원인데, 그 피담보채권액은 이를 초과하므로" -/
  f3 : w.acts = [⟨.encumbered 1646000000 1020000000, .self, none, none, none⟩]
  /-- [s4] 원문: "부산고법 2005. 9. 14. 선고 2005노332 판결" -/
  f4 : w.lowerOn = some 20050914

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그러한 약정이나 능력이 있는 것처럼 피해자들을 기망한 사실을 인정한 조치는 정당한 것으로 수긍이 가고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ sumActs w.acts = 626000000 ∧ ∀ e, w.endedOn = some e → 19901231 ≤ e → e ≤ 20050914 → Applies w 626000000 (some ⟨2, 500000000, 1, 3⟩) := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], by rw [hf.f3]; decide, ?_⟩
  intro e he h1 h2
  have h3 : ¬ e < 19840101 := by unfold Date at *; omega
  have h4 : (19840101 : Nat) ≤ e := by unfold Date at *; omega
  have h5 : ¬ e < 19901231 := by unfold Date at *; omega
  simp only [Applies, he, hf.f1, hf.f4]
  refine ⟨h2, ?_⟩
  simp [lightest, versionAt, versions, Version.bracket, weight, List.filter, List.find?, h1, h3, h4, h5]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.encumbered 1646000000 1020000000, .self, none, none, none⟩]
    lowerOn := some 20050914
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2005Do7288
