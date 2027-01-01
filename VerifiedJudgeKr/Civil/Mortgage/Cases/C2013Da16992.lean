import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2017-12-21 선고 2013다16992 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2017-12-21_2013다16992.md` (sha256 `553ebbe39a1351e8…`).
문장 대장: `docs/mort360/ledger/2013다16992.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2013Da16992

namespace I1

/-!
## 쟁점 2013다16992-1 — 검증용(사후 검증)

법원의 결론: 먼저 우선변제받은 만큼 나머지 목적물의 최고액이 준다
[s31] 원문: "피고는 이 사건 공매절차에서 그 공제 후의 채권최고액 범위 내에서만 이 사건 공동근저당권의 피담보채권에 대하여 배당받을 수 있다"

이 판결이 스스로 세운 법리로 증명함: max_deduct, max_deduct_reorg
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "채권최고액이 71억 5,000만 원인 이 사건 공동근저당권" -/
  f1 : w.kind = some .keun
  /-- [s29] 원문: "이 사건 공동근저당권에 대하여 그 목적 부동산 중 일부인 이 사건 제1부동산" -/
  f2 : w.jointLien = some true
  /-- [s29] 원문: "회생담보권으로 인정받고, 이에 기초하여 회생계획에 따라 4,109,272,480원을" -/
  f3 : w.receipt = some .reorganizationPlan
  /-- [s29] 원문: "채권최고액이 71억 5,000만 원" -/
  f4 : w.maxAmount = some 7150000000
  /-- [s9] 원문: "합계 4,109,272,480원을 받았다" -/
  f5 : w.received = some 4109272480

theorem holding (w : World) (hf : Findings w) : RemainingMax w 3040727520 := by
  refine ⟨⟨hf.f1, hf.f2, _, hf.f3, Or.inl trivial⟩, _, _, hf.f4, hf.f5, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun,
    jointLien := some true,
    receipt := some .reorganizationPlan,
    maxAmount := some 7150000000,
    received := some 4109272480 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2013Da16992
