import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2010-06-24 선고 2007두16493 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-06-24_2007두16493.md` (sha256 `81eb1d60661aeaf6…`).
문장 대장: `docs/nts26/ledger/2007두16493.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2007Du16493

namespace I1

/-!
## 쟁점 2007두16493-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s24] 원문: "이와 같은 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: ruling_cures_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "위 판결이 확정된 날로부터 1년이 경과하기 전에" -/
  f1 : ∃ r, w.rulingFinal = some r ∧ w.assessed ≤ r + 10000
  /-- [s23] 원문: "그 고지절차에 하자가 있다는 이유로 취소판결이 선고되어 확정된 사실" -/
  f2 : w.rulingGranted = true
  /-- [s34] 원문: "원고 1, 원고 2, 원고 3, 원고 4가 제2차 부과처분에 대하여 서울행정법원 2002구합27719호로 취소소송을 제기하였고" -/
  f3 : w.rulingParty = true
  /-- [s23] 원문: "위 각 수유재산을 포함한 전체 상속재산 및 수유재산을 그대로 과세대상으로 보아 이 사건 부과처분을 한 사실" -/
  f4 : w.rulingSamePeriod = true
  /-- [s10] 원문: "상속인별로 상속재산 점유비율에 해당하는 상속지분과 그에 맞추어 산정한 개별납부세액이 기재된 ‘상속인 또는 수유자별 납부할 상속세액 및 연대납세의무자 명단’을 따로 통지한 사실" -/
  f6 : w.itemizedNotice = true
  /-- [s23] 원문: "전체 상속재산 및 수유재산을 그대로 과세대상으로 보아 이 사건 부과처분을 한 사실" -/
  f7 : w.sameBase = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "증액된 부분에 대하여 그 고지절차에 하자가 있다는 이유로 취소판결이 선고되어 확정된 사실" -/
  a1 : w.rulingGround = some .noticeDefect

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RulingSpecial w := by
  obtain ⟨r, hr, h1⟩ := hf.f1
  exact ⟨r, hr, h1, hf.f2, hf.f3, hf.f4, Or.inr ⟨hf.f7, Or.inl ⟨ha.a1, hf.f6⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rulingFinal := some 20000101
    rulingGranted := true
    rulingParty := true
    rulingSamePeriod := true
    rulingGround := some .noticeDefect
    itemizedNotice := true
    sameBase := true }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨⟨20000101, rfl, by decide⟩, rfl, rfl, rfl, rfl, rfl⟩, ⟨rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007두16493-2 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s35] 원문: "이와 같은 원심의 판단은 정당하고"

**미증명** (no_facts): 원고 5에 대한 처분이 제1항 기간이 지난 뒤라는 점(Expired w)을 끌어낼 날짜가 판결문에 없다. 상속세 신고기한(기산일)과 이 사건 부과처분일을 말하는 인정사실 구절이 없고(2004. 3. 2. 결정결의서는 상고이유 요지에만 나온다), 상속개시일 1991. 5. 14.경만 있다. 판결 당사자가 아니어서 쟁송 특례를 쓸 수 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "위 취소소송의 당사자가 아니어서 그 판결의 효력이 미치지 않는 원고 5" -/
  f1 : w.rulingParty = false
  /-- [s34] 원문: "새로이 상속세의 경정처분을 할 수 없다" -/
  f2 : w.tax = .inheritance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ RulingSpecial w := by
  have _ := hf.f2
  exact not_rulingSpecial_of_not_party w hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .inheritance }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Limitation.Cases.C2007Du16493
