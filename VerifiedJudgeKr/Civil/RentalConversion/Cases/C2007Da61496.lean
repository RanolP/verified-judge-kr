import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2008-11-27 선고 2007다61496 (소유권이전등기절차이행)

원문: precedent-kr `민사/대법원/대법원_2008-11-27_2007다61496.md` (sha256 `e5e8ffec667853cf…`).
문장 대장: `docs/rent21/ledger/2007다61496.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2007Da61496

namespace I1

/-!
## 쟁점 2007다61496-1 — 보정용

법원의 결론: 우선 분양전환 대상자가 아니다
[s19] 원문: "세대주임을 인정할 증거가 없어 우선수분양 자격이 없다는 원심의 판단은 정당하고"

**미증명** (vocab_gap): 법원은 원고가 세대주가 아니라고 인정한 것이 아니라 '세대주임을 인정할 증거가 없어' 자격이 없다고 했다(증명책임). householder = some false는 이 구절보다 더 말하고, 증명책임은 규칙의 어휘 밖이다. 2021년 개정법의 미완료 주택(pending2021)이 아니라는 조건 아래, 1994년 법이 적용되고 그 자격에 세대주 요건이 필요하다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "2004. 11. 30. 이미 분양전환시기가 도래하였으므로" -/
  f1 : w.convDate = some 20041130

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.pending2021 ≠ some true → Governs w .act1994 ∧ (HomelessTrack w → w.householder = some true) := by
  intro hp
  have hg : Governs w .act1994 := by
    simp [Governs, hf.f1, lawAt, hp]
  refine ⟨hg, ?_⟩
  rintro ⟨M, hM, -, hh, -⟩
  exact hh (governs_unique w hM hg)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    convDate := some 20041130 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007다61496-2 — 보정용

법원의 결론: 그 법이 적용된다
[s18] 원문: "개정된 법 제15조 제1항의 규정이 적용되지 않는다"

**미증명** (rule_gap): 분양전환 시기(2004. 11. 30.)는 인정됐지만, 규칙의 Governs는 pending2021 = some true이면 날짜와 관계없이 2021년 개정법을 고른다. 2008년 판결이라 pending2021이 참일 수 없으나 판결문에 그것을 말하는 구절이 없고, 선고일에서 미루어 전제로 넣을 수는 없다. pending2021이 참이 아니라는 조건 아래에서만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "2004. 11. 30. 이미 분양전환시기가 도래하였으므로" -/
  f1 : w.convDate = some 20041130

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.pending2021 ≠ some true → Governs w .act1994 := by
  intro hp
  simp [Governs, hf.f1, lawAt, hp]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    convDate := some 20041130 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2007Da61496
