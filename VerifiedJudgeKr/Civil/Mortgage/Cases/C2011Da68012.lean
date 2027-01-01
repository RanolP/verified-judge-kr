import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2012-01-12 선고 2011다68012 (소유권말소등기)

원문: precedent-kr `민사/대법원/대법원_2012-01-12_2011다68012.md` (sha256 `8db70fb32b97ad38…`).
문장 대장: `docs/mort360/ledger/2011다68012.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2011Da68012

namespace I1

/-!
## 쟁점 2011다68012-1 — 보정용

법원의 결론: 먼저 우선변제받은 만큼 나머지 목적물의 최고액이 준다
[s24] 원문: "채권최고액 전부를 배당받음으로써 소멸하였다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: max_deduct, max_exhausted
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "채권최고액 3억 7,500만 원의 근저당권설정등기" -/
  f1 : w.kind = some .keun
  /-- [s15] 원문: "각 2400분의 660 지분을 공동담보로 하여" -/
  f2 : w.jointLien = some true
  /-- [s23] 원문: "채권최고액 3억 7,500만 원을 배당받았음을 알 수 있는바" -/
  f3 : w.receipt = some .auctionDividend
  /-- [s17] 원문: "채권최고액 3억 7,500만 원" -/
  f4 : w.maxAmount = some 375000000
  /-- [s23] 원문: "3억 7,500만 원을 배당받았음" -/
  f5 : w.received = some 375000000
  /-- [s15] 원문: "소외 1 소유의 각 2400분의 660 지분을 공동담보로 하여" -/
  f6 : w.ownerB = some .surety

theorem holding (w : World) (hf : Findings w) : JointLienGone w := by
  refine ⟨⟨⟨hf.f1, hf.f2, _, hf.f3, Or.inl trivial⟩, _, _, hf.f4, hf.f5, by decide⟩, hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    jointLien := some true
    receipt := some .auctionDividend
    maxAmount := some 375000000
    received := some 375000000
    ownerB := some .surety }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2011Da68012
