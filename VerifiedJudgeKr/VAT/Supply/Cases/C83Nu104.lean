import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1983-10-25 선고 83누104 (부과가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-10-25_83누104.md` (sha256 `6ceca19b9459f465…`).
문장 대장: `docs/vat6/ledger/83누104.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C83Nu104

namespace I1

/-!
## 쟁점 83누104-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s9] 원문: "이에 대하여는 과세할 수 없는 것이라고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: line_of_business_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "귀금속소매업 부분의 재고품, 상품진열대등 비품" -/
  f1 : w.object = some .movable
  /-- [s8] 원문: "대금 16,000,000원에 양도" -/
  f2 : w.cause = some .sale
  /-- [s8] 원문: "위 시계 및 귀금속소매업을 경영하여" -/
  f3 : w.business = some .retail
  /-- [s8] 원문: "귀금속소매업 부분의 재고품, 상품진열대등 비품, 가공임채무등 사업에 관한 권리, 의무일체를 포괄하여" -/
  f4 : w.excluded = some []
  /-- [s8] 원문: "1981.10.중순경에 이르러 위 사업중 귀금속소매업 부분만은 분리하여 소외 2에게 양도하기로 방침을 세우게 되자" -/
  f5 : 19811001 ≤ w.date ∧ w.date ≤ 19811031
  /-- [s8] 원문: "위 소외 2로부터 귀금속소매업의 신규등록증을 교부하게 된" -/
  f6 : w.transfereeSameBusiness = some true
  /-- [s8] 원문: "위 점포내부를 남북으로 구분하여 북쪽으로는 시계점포를 남쪽으로는 귀금속점포를 시설하여 놓고" -/
  f7 : w.transferUnit = some .separateLine

theorem holding (w : World) (hf : Findings w) : Excluded w ∧ LineTransferOk w := by
  have h1 : 19811001 ≤ w.date := hf.f5.1
  have h2 : w.date ≤ 19811031 := hf.f5.2
  refine ⟨Or.inl ⟨Or.inl ⟨[], hf.f4, by simp⟩, ?_, ?_, ?_, ?_, ?_⟩, hf.f7, Nat.lt_of_le_of_lt h2 (by decide)⟩
  · exact fun h => absurd (Nat.le_trans h.1 h2) (by decide)
  · exact fun h => absurd (Nat.le_trans h.1 h2) (by decide)
  · exact fun h => absurd (Nat.le_trans h h2) (by decide)
  · intro h
    simp [hf.f6] at h
  · intro h
    simp [hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable
    cause := some .sale
    business := some .retail
    excluded := some []
    date := 19811031
    transfereeSameBusiness := some true
    transferUnit := some .separateLine }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C83Nu104
