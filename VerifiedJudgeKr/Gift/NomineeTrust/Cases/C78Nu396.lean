import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1979-01-16 선고 78누396 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1979-01-16_78누396.md` (sha256 `c2ab8933660e1892…`).
문장 대장: `docs/gift45/ledger/78누396.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C78Nu396

namespace I1

/-!
## 쟁점 78누396-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s14] 원문: "그러한 사실관계 아래의 원심의 위 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s9] 원문: "원고명의로 소유권이전등기를 경료하고 당사자간에 공정증서를 작성하여 그 소유권의 명의를 원고앞으로 이전하되 수탁자인 원고는 그 소유권의 명의가 자기에게 있음을 기화로 동 토지들을 처분하여서는 아니되고 언제든지 그 신탁계약해지와 동시에 소유권의 명의를 환원하여 주기로 하는 약정을 한 사실, 그후 1977.4.15 원고는 위 토지들에 대한 명의를 위 한용범앞으로 돌려준 사실" -/
  f3 : ∃ d, w.regDate = some d ∧ d ≤ 19770415
  /-- [s9] 원문: "본건 토지들을 매수하여" -/
  f4 : w.asset = .land
  /-- [s9] 원문: "원고명의로 소유권이전등기를 경료하고" -/
  f5 : w.record = .landRegistry
  /-- [s9] 원문: "원고앞으로 소유권의 명의를 이전하여 두기로 원고와 합의하여" -/
  f6 : w.consent = some true
  /-- [s9] 원문: "1977.4.15 원고는 위 토지들에 대한 명의를 위 한용범앞으로 돌려준 사실" -/
  f7 : w.returnKind = .assetToTrustor
  /-- [s9] 원문: "1977.4.15 원고는 위 토지들에 대한 명의를 위 한용범앞으로 돌려준 사실" -/
  f8 : w.returnDate = some 19770415

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "신탁법 제1조 제2항에 규정하는 신탁법상의 신탁이라고 할 수 없고" -/
  a1 : ¬ w.statutoryTrust
  /-- [s10] 원문: "그 신탁관계는 이른바 명의신탁 또는 수동신탁이라고 할 것이고" -/
  a2 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Deemed w := by
  have _ := hf.f6
  obtain ⟨d, hd, hle⟩ := hf.f3
  intro h
  rcases h with h | h | h
  · have h1 := h.1
    simp only [Has, hf.f1, hf.f2, hd] at h1
    rcases h1 with h1 | h1
    · exact h1
    · exact absurd (Nat.le_trans h1 hle) (by decide)
  · have h2 := h.2.2.1
    simp [hf.f5] at h2
  · exact ha.a1 h.2.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19770415
    asset := .land
    record := .landRegistry
    consent := some true
    returnKind := .assetToTrustor
    returnDate := some 19770415
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, ⟨19770415, rfl, by decide⟩, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h, trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C78Nu396
