import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2015-10-29 선고 2011두23016 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-10-29_2011두23016.md` (sha256 `cf4168f98f1e408d…`).
문장 대장: `docs/pit94/ledger/2011두23016.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C2011Du23016

namespace I1

/-!
## 쟁점 2011두23016-1 — 검증용(사후 검증)

법원의 결론: 과세대상 자산의 양도로 과세한 것이 적법하다
[s20] 원문: "이 사건 토지에 관한 양도소득에 포함되어 양도소득세의 과세 대상이 된다고 봄이 타당하다"

이 판결이 스스로 세운 법리로 증명함: structure_in_land
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고는 2007. 9. 3. 용남고속 주식회사에 이 사건 부동산을 90억 원에 양도하면서" -/
  f1 : w.transferDate = some 20070903
  /-- [s16] 원문: "이 사건 교습장은 이 사건 토지에 철근콘크리트로 바닥을 조성하고 아스팔트 포장을 하여 축조된 구조물" -/
  f2 : w.asset = some .structureOnLand
  /-- [s18] 원문: "이 사건 부동산을 90억 원에 양도하면서, 이 사건 토지와 건물의 양도대금을 합계 87억 원으로, 이 사건 교습장의 양도대금을 3억 원으로 각각 정하였고" -/
  f3 : w.soldWithLand = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "이 사건 토지와 일체화되어 토지로부터 분리복구가 불가능하고 만일 이를 토지로부터 분리하게 되면 그 경제적 가치가 소멸하여 거래상 독립한 권리의 객체로 볼 수 없게 될 것이 분명" -/
  a1 : w.integratedWithLand

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LandItem w ∧ (¬ w.realEstateBusiness → Taxable w) := by
  have hl : LandItem w := ⟨Or.inl ⟨20070903, hf.f1, by decide⟩, Or.inr (Or.inr (Or.inl ⟨hf.f2, hf.f3, ha.a1⟩))⟩
  exact ⟨hl, fun hb => ⟨Or.inl hl, hb⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 20070903
    asset := some .structureOnLand
    soldWithLand := true
    integratedWithLand := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.CapitalAsset.Cases.C2011Du23016
