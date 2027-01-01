import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 서울지법 남부지원 1992-11-03 선고 90가합25783 (해고무효확인등)

원문: precedent-kr `민사/하급심/서울지법 남부지원_1992-11-03_90가합25783.md` (sha256 `604f1aa896668336…`).
문장 대장: `docs/cba32/ledger/90가합25783.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C90GaHap25783

namespace I1

/-!
## 쟁점 90가합25783-1 — 검증용(사후 검증)

법원의 결론: 문제 된 날에 단체협약이 실효되어 있다
[s31] 원문: "위 단체협약은 위 효력기간인 1990.8.18.을 경과함으로써 실효되었다 할 것이고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "그 유효기간이 1989.5.19.부터 1990.5.18.까지이며(제87조)" -/
  f1 : w.agreedEnd = some 19900518
  /-- [s31] 원문: "단체협약 갱신교섭이 합의에 이르지 못하였을 시는 3개월간 계속 효력을 유지하도록 규정되어 있는(제88조) 사실" -/
  f2 : w.ext = some (.fixedUntil 19900818)
  /-- [s31] 원문: "1990.8.25.과 같은 해 9.20.에 이루어진 위 사람들에 대한 각 징계해고" -/
  f3 : w.atDate = some 19900825

theorem holding (w : World) (hf : Findings w) : LapsedSince w := by
  exact ⟨_, hf.f3, fun t h => ⟨t, rfl, Or.inl ⟨_, hf.f1, Nat.lt_of_lt_of_le (by decide) h⟩, Or.inr (Or.inr (Or.inr ⟨_, hf.f2, Nat.lt_of_lt_of_le (by decide) h⟩))⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    agreedEnd := some 19900518
    ext := some (.fixedUntil 19900818)
    atDate := some 19900825 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90가합25783-2 — 검증용(사후 검증)

법원의 결론: 그 조항이 더는 근로관계를 규율하지 않는다
[s31] 원문: "근로조건에 관한 규정이 아닌 징계절차에 관한 위 단체협약상의 규정은 더 이상 적용이 없게 되었으므로"

**미증명** (rule_gap): 법원은 징계절차 조항이 근로조건에 관한 규정이 아니어서 실효 뒤 적용되지 않는다고 보았다. 규칙은 해고절차 조항(.dismissal)을 개별적 노동조건(Individual)으로 분류해 실효 뒤에도 남는 쪽으로 보므로 조항의 성격에서 법원과 반대다. 새 규범·동의로 바뀌었거나 기한이 찼다는 사정도 없어 NotPersists가 서지 않는다. 새 단체협약이 체결되지 않은 사실은 인정되었으나(s31), 새 취업규칙과 개별 동의가 없었다는 인정은 없어 after = unchanged를 옮기지 않았고, 그래서 규칙에서 Persists가 끝까지 나오지는 않는다. 같은 쟁점에서 92가합3355는 규칙과 같은 쪽이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "그 유효기간이 1989.5.19.부터 1990.5.18.까지이며(제87조)" -/
  f1 : w.agreedEnd = some 19900518
  /-- [s31] 원문: "단체협약 갱신교섭이 합의에 이르지 못하였을 시는 3개월간 계속 효력을 유지하도록 규정되어 있는(제88조) 사실" -/
  f2 : w.ext = some (.fixedUntil 19900818)
  /-- [s31] 원문: "1990.8.25.과 같은 해 9.20.에 이루어진 위 사람들에 대한 각 징계해고" -/
  f3 : w.atDate = some 19900825
  /-- [s31] 원문: "징계절차에 관한 위 단체협약상의 규정" -/
  f4 : w.clause = some .dismissal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : AfterLapse w := by
  exact Or.inl ⟨_, hf.f3, Or.inl ⟨_, hf.f1, by decide⟩, Or.inr (Or.inr (Or.inr ⟨_, hf.f2, by decide⟩))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    agreedEnd := some 19900518
    ext := some (.fixedUntil 19900818)
    atDate := some 19900825
    clause := some .dismissal }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 90가합25783-3 — 검증용(사후 검증)

법원의 결론: 쟁의행위가 찬반투표·조정 절차의 흠으로 정당성을 잃는다
[s25] 원문: "노동쟁의조정법에 따른 신고나 냉각기간을 거치지 아니한 채 사무실을 점거하여 농성하게 하거나 냉각기간을 거치지 아니한 채 사무실을 점거하여 농성하게 하거나 태업을 하게 함으로써 불법적인 쟁위행위를 주도하였고"

**미증명** (no_facts): 신고와 냉각기간을 거치지 않은 점(MediationMissing)은 증명된다. 규칙의 ProcedureBad는 그 때문에 부당한 결과를 초래할 우려(undueHarm)가 있다는 판단도 요구하는데, 판결문에는 절차 위반과 그 우려를 이어 말하는 구절이 없다. 막대한 손해를 입게 했다는 s25의 말은 목적·태양까지 합친 불법쟁의 전체의 결과다. 법원은 절차 위반 자체를 위법 사유로 보았을 뿐이고, 찬반투표를 했는지는 인정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "1990.5.8.부터 같은 해 5.25.까지 사이에" -/
  f1 : w.strikeOn = some 19900508
  /-- [s17] 원문: "노동쟁의 발생신고나 쟁의행위신고를 하지 아니한 채" -/
  f2 : w.coolingMet = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : MediationMissing w := by
  exact ⟨_, hf.f1, Or.inr ⟨by decide, hf.f2⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    strikeOn := some 19900508
    coolingMet := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.CollectiveAgreement.Cases.C90GaHap25783
