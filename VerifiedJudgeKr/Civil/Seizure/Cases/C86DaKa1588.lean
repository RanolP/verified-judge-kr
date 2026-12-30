import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1987-03-24 선고 86다카1588 (전부금)

원문: precedent-kr `민사/대법원/대법원_1987-03-24_86다카1588.md` (sha256 `2c2f088808b80d87…`).
문장 대장: `docs/seiz246/ledger/86다카1588.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C86DaKa1588

namespace I1

/-!
## 쟁점 86다카1588-1 — 보정용

법원의 결론: 압류·전부명령은 실체상 효력이 없다
[s25] 원문: "위 김광아, 강신현의 이 사건 압류 및 전부명령은 위 압류가 금지된 노임에 상당한 공사금채권에 대하여는 실체법상 강행법규에 위반되는 무효의 채권에 대하여 한 것이 되고"

이 판결이 스스로 세운 법리로 증명함: exempt_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "금 168,254,641원이 당해공사의 노무자에게 지급할 노임에 해당하는 채권" -/
  f1 : w.kind = some .builderWages
  /-- [s16] 원문: "이 사건에 있어서는 전부명령이 발부된때 시행중이던" -/
  f2 : w.banInForce = some true
  /-- [s8] 원문: "판시 각 압류 및 전부명령이 발하여져 그 명령들이 각 그무렵 피고에게 송달된 사실들" -/
  f3 : w.thirdServed = some true
  /-- [s25] 원문: "위 김광아, 강신현의 이 사건 압류 및 전부명령" -/
  f4 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : Ineffective w := by
  exact Or.inr (Or.inl (.special hf.f1 (by simp) hf.f2))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .builderWages
    banInForce := some true
    thirdServed := some true
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C86DaKa1588
