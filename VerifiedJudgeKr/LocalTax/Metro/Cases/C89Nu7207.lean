import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1990-02-13 선고 89누7207 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-02-13_89누7207.md` (sha256 `f0478f218e939ce8…`).
문장 대장: `docs/metro13/ledger/89누7207.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C89Nu7207

namespace I1

/-!
## 쟁점 89누7207-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s10] 원문: "원심이 적법히 확정한 사실관계에 의하여 원심의 판단을 살펴보면, 이는 당원의 위 견해와 취지를 같이하는 것이어서 옳고"

이 판결이 스스로 세운 법리로 증명함: moved_hq_not_branch
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s9] 원문: "피고가 이 사건 부동산취득등기를 대도시내의 법인지점설치에 따른 부동산취득등기로 보아 등록세중과세율을 적용하여 한 이 사건 부과처분" -/
  f3 : w.basis = .metroCorp
  /-- [s9] 원문: "등록세중과세율을 적용하여 한 이 사건 부과처분" -/
  f4 : w.tax = .registration
  /-- [s9] 원문: "피고가 이 사건 부동산취득등기를 대도시내의 법인지점설치에 따른 부동산취득등기로 보아" -/
  f5 : w.eventKind = .branch
  /-- [s9] 원문: "1986.7.1. 이 사건 부동산의 취득등기를 마치고" -/
  f6 : w.regDate = some 19860701
  /-- [s9] 원문: "원고는 1967.7.26. 대도시내에 본점을 두고 설립된 법인으로" -/
  f7 : w.ownIncDate = some 19670726
  /-- [s9] 원문: "원고의 본점을 이 사건 부동산소재지로 이전하여 대표이사 등 임직원이 그곳에 상주하면서 원고의 모든 대내외적 활동을 하여 왔으며, 종전의 본점은 위 임대부동산이 있는 외에 아무런 인적, 물적 설비를 갖추고 있지 아니하였던 사실" -/
  f8 : w.branchIsMovedHq = some true
  /-- [s9] 원문: "종전의 본점 소재지인 서울 성동구 (주소 생략) 소재 본점사무실 및 시계제조공장을 폐쇄하기로" -/
  f9 : w.fromPlace = some .seoul
  /-- [s9] 원문: "원고는 1986.7.1. 당해 대도시내에 본점을 이전하였다" -/
  f10 : w.eventPlace = some .seoul ∨ w.eventPlace = some .capital
  /-- [s9] 원문: "종전 본점소재지로부터 인적, 물적 시설을 이 사건 부동산소재지로 이전하여" -/
  f11 : w.oldHqEquipped = some true

theorem holding (w : World) (hf : Findings w) : ¬ Heavy w := by
  apply not_heavy_of_not_trigger w hf.f3
  intro ht
  simp only [TriggerMet, hf.f5] at ht
  have hk : w.oldHqEquipped ≠ some false := by simp [hf.f11]
  rcases hf.f10 with hp | hp
  · exact ht.2.2.1 ⟨hf.f8, hk, .seoul, .seoul, hf.f9, hp, Or.inl ⟨trivial, rfl, fun h => by cases h.1⟩⟩
  · exact ht.2.2.1 ⟨hf.f8, hk, .seoul, .capital, hf.f9, hp, Or.inl ⟨trivial, rfl, fun h => by cases h.1⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    regDate := some 19860701
    ownIncDate := some 19670726
    branchIsMovedHq := some true
    fromPlace := some .seoul
    eventPlace := some .seoul
    oldHqEquipped := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C89Nu7207
