import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 1978-09-14 선고 78노704 (공문서위조등피고사건)

원문: precedent-kr `형사/하급심/서울고등법원_1978-09-14_78노704.md` (sha256 `5f42ef00a5474ce1…`).
문장 대장: `docs/agg3/ledger/78노704.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C78No704

namespace I1

/-!
## 쟁점 78노704-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s49] 원문: "피고인 A의 판시 제2의 소위는 특정범죄가중처벌등에관한법률 제2조 제1항 제2호"

**미증명** (no_facts): 순환: 여러 차례의 수뢰가 포괄일죄인지가 항소이유여서 s17의 '단일한 범의에서 계속적이고도 동일한 명목으로'를 전제로 받을 수 없다. 또 유죄로 인정된 수수의 날짜가 이 판결문에 없다(원심판결의 범죄사실을 인용했고, s60의 날짜는 무죄로 본 부분이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s49] 원문: "특정범죄가중처벌등에관한법률 제2조 제1항 제2호" -/
  f1 : w.law = .bribe
  /-- [s50] 원문: "형법 제129조 제1항" -/
  f2 : w.base = some .bribery
  /-- [s17] 원문: "금 4,800,000원의 뇌물을 수수한 사실이 인정되는 바" -/
  f3 : w.acts = [⟨.cash 4800000, .self, none, none, none⟩]
  /-- [s17] 원문: "금 4,800,000원의 뇌물을 수수한 사실이 인정되는 바" -/
  f4 : w.exhaustive = true
  /-- [s17] 원문: "수회에 걸쳐 뇌물을 수수하였다" -/
  f5 : w.multi = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ sumActs w.acts = 4800000 ∧ (w.giversDiffer ≠ some true → w.singleIntent → w.sameMethod → OneCrime w) := by
  refine ⟨by simp [Covered, hf.f1, hf.f2], by rw [hf.f3]; simp [sumActs, Gain.value], fun hG hs hm => ?_⟩
  exact Or.inr ⟨hf.f5, Or.inr ⟨hs, hm, Or.inl ⟨hf.f1, hG⟩⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 4800000, .self, none, none, none⟩]
    exhaustive := true
    multi := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 78노704-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s44] 원문: "피고인 B의 판시 제3의(다)항 소위는 각"

**미증명** (no_facts): 피고인 B의 20회 수수가 단일한 범의에서 나왔다는 구절이 없다(s17의 '단일한 범의'는 피고인 A에 대한 판단이다). 또 제1심 선고일이 적혀 있지 않아 끝난 날의 하한만으로는 시행본이 정해지지 않는다. 판결 자신의 선고일은 대장의 문장에 없어 출처로 쓸 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s45] 원문: "특정범죄가중처벌등에관한법률 제2조 제1항 제2호" -/
  f1 : w.law = .bribe
  /-- [s47] 원문: "형법 제129조 제1항" -/
  f2 : w.base = some .bribery
  /-- [s29] 원문: "매월 말경 같은 장소에서 같은 명목으로 금 10만원씩 전후 20회에 걸쳐 도합 200만원을 교부받아" -/
  f3 : w.acts = [⟨.cash 2000000, .self, none, none, none⟩]
  /-- [s29] 원문: "도합 200만원" -/
  f4 : w.exhaustive = true
  /-- [s29] 원문: "전후 20회에 걸쳐" -/
  f5 : w.multi = some true
  /-- [s29] 원문: "1973.5월경" -/
  f6 : w.startedNotBefore = some 19730501
  /-- [s29] 원문: "1974.12. 말까지" -/
  f7 : w.endedNotBefore = some 19741201
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.endedOn = none
  /-- [s29] 원문: "공소외 F로부터" -/
  f9 : w.giversDiffer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "매월 말경 같은 장소에서 같은 명목으로 금 10만원씩" -/
  a1 : w.sameMethod

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.foreignGiver ≠ some true → w.singleIntent → ∀ j, w.lowerOn = some j → 19741201 ≤ j → j < 19801218 → Meets w 2 := by
  intro hF
  intro hs j hj h1 h2
  have k0 : ¬ (19801218 : Nat) ≤ j := fun h => absurd (Nat.lt_of_le_of_lt h h2) (by decide)
  have k1 : ¬ (19901231 : Nat) ≤ j := fun h => absurd (Nat.lt_of_le_of_lt h h2) (by decide)
  have k2 : ¬ (20060330 : Nat) ≤ j := fun h => absurd (Nat.lt_of_le_of_lt h h2) (by decide)
  refine ⟨by simp [Covered, hf.f1, hf.f2], fun _ h => absurd h hF, 2000000, ⟨2, 500000, 1, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f5, Or.inr ⟨hs, ha.a1, Or.inl ⟨hf.f1, by rw [hf.f9]; decide⟩⟩⟩, Or.inr (Or.inr ⟨19730501, Or.inr hf.f6, by simp only [coveredFrom, hf.f1, hf.f2]; decide⟩), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · simp only [Applies, hf.f1, hf.f8, hf.f7, hj]
    exact ⟨h1, by simp [lightest, versionAt, versions, List.filter, k0, k1, k2, Version.bracket, List.find?], by simp [versions, List.filter, k0, k1, k2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 2000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    startedNotBefore := some 19730501
    endedNotBefore := some 19741201
    sameMethod := True
    giversDiffer := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 78노704-3 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s44] 원문: "피고인 A의 판시 제1의 (나)항 소위"

**미증명** (no_facts): 피고인 A의 판시 제1의 (나)죄는 원심판결의 범죄사실을 인용했을 뿐이어서 받은 액수, 횟수, 날짜를 적은 구절이 없다. 추징액 640만 원에서 480만 원을 뺀 값으로 짐작할 수 있으나 판결문이 그렇게 말하지 않아 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s45] 원문: "특정범죄가중처벌등에관한법률 제2조 제1항 제2호" -/
  f1 : w.law = .bribe
  /-- [s47] 원문: "형법 제129조 제1항" -/
  f2 : w.base = some .bribery

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

end VJK.Crim.AmountTier.Cases.C78No704
