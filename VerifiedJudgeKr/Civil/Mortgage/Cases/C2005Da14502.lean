import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2006-10-27 선고 2005다14502 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2006-10-27_2005다14502.md` (sha256 `610b6255e5f7662e…`).
문장 대장: `docs/mort360/ledger/2005다14502.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2005Da14502

namespace I1

/-!
## 쟁점 2005다14502-1 — 보정용

법원의 결론: 먼저 우선변제받은 만큼 나머지 목적물의 최고액이 준다
[s20] 원문: "이 사건 부동산에 대한 임의경매절차에서 다시 반복하여 공동근저당권자로서의 우선변제권의 행사를 주장할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: max_deduct
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "채권최고액 3억 6,000만 원의 제3순위 근저당권설정등기를" -/
  f1 : w.kind = some .keun
  /-- [s8] 원문: "부천시 각 토지(이하 ‘부천시 토지’라 한다)를 공동담보로 하는" -/
  f2 : w.jointLien = some true
  /-- [s8] 원문: "부천시 토지의 수용보상금에 대한 배당절차에서 위 수용보상금에 대한 압류권자의 지위로 3억 6,000만 원을 배당받아" -/
  f3 : w.receipt = some .compensationDividend
  /-- [s8] 원문: "채권최고액 3억 6,000만 원" -/
  f4 : w.maxAmount = some 360000000
  /-- [s8] 원문: "3억 6,000만 원을 배당받아" -/
  f5 : w.received = some 360000000

theorem holding (w : World) (hf : Findings w) : RemainingMax w 0 := by
  refine ⟨⟨hf.f1, hf.f2, _, hf.f3, Or.inl trivial⟩, _, _, hf.f4, hf.f5, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun,
    jointLien := some true,
    receipt := some .compensationDividend,
    maxAmount := some 360000000,
    received := some 360000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2005Da14502
