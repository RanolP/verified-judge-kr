import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2002-11-08 선고 2002다7527 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2002-11-08_2002다7527.md` (sha256 `847f711f93c7c1b3…`).
문장 대장: `docs/seiz246/ledger/2002다7527.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2002Da7527

namespace I1

/-!
## 쟁점 2002다7527-1 — 보정용

법원의 결론: 전부명령은 효력이 있다(판결이 판단한 무효 사유가 서지 않는다)
[s29] 원문: "이에 대한 채권압류 및 전부명령은 유효하다고 할 것이다"

**미증명** (no_facts): 순환: 다툰 점은 계약 체결 전의 공사대금채권에 피전부적격이 있는지이고, hasBasis(발생의 기초·특정), hasFaceValue(권면액), expected(가까운 장래의 발생 기대)는 그에 대한 법원의 결론 구절에만 나온다. 또 전부명령이 확정되었다는 인정사실 구절이 없어 Settled도 세울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1999. 6. 24. 위의 법원으로부터 채권압류 및 전부명령을 받았고" -/
  f1 : w.ordered = some 19990624
  /-- [s29] 원문: "위의 채권압류 및 전부명령 정본이 1999. 6. 25. 11:00.경 전라북도에 송달되었고" -/
  f2 : w.servedOn = some 19990625
  /-- [s29] 원문: "1999. 6. 25. 11:00.경 전라북도에 송달되었고, 그 날 12:50경 이후에 전라북도와 소외 회사간에 이 사건 공사도급계약이 체결되었다는 것이므로" -/
  f3 : w.claim = some .prospective
  /-- [s8] 원문: "이 사건 공사대금채권'이라고 한다) 중 25억 원의 부분에 대하여" -/
  f4 : w.seized = some 2500000000
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.rectified = none
  /-- [s8] 원문: "채권압류 및 전부명령을 받았고" -/
  f6 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.order = some .transfer ∧ ServedThird w ∧ (w.hasBasis = some true → w.hasFaceValue = some true → w.expected → ClaimFit w) := by
  exact ⟨hf.f6, Or.inl ⟨19990625, by simp [serviceDate, hf.f5, hf.f2]⟩, fun h v e => Or.inr (Or.inr ⟨hf.f3, h, v, e⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    ordered := some 19990624
    servedOn := some 19990625
    claim := some .prospective
    seized := some 2500000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2002Da7527
