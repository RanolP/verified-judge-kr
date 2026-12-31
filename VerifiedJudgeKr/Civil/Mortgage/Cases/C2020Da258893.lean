import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2024-06-13 선고 2020다258893 (부당이득금[공동저당권과 동순위로 배당받는 채권이 있는 경우 민법 제368조 제1항 ‘각 부동산 경매대가’의 의미 및 구체적인 배당액 산정방법이 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2024-06-13_2020다258893.md` (sha256 `31a28ec0bfd4d671…`).
문장 대장: `docs/mort360/ledger/2020다258893.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2020Da258893

namespace I1

/-!
## 쟁점 2020다258893-1 — 검증용(사후 검증)

법원의 결론: 경매대가에 비례해 분담한다
[s26] 원문: "반소원고의 피담보채권에 각 안분된 금액을 각 경매대가로 삼아 그 경매대가에 비례하여"

이 판결이 스스로 세운 법리로 증명함: same_rank_base
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "반소원고의 공동근저당권의 목적물인 (호수 2 생략), (호수 3 생략), (호수 4 생략)" -/
  f1 : w.jointLien = some true
  /-- [s26] 원문: "동시배당이 이루어지는 이 사건 경매절차" -/
  f2 : w.dist = some .simultaneous
  /-- [s11] 원문: "이 사건 건물 중 (호수 2 생략), (호수 3 생략), (호수 4 생략)에 대하여 채권최고액 2억 8,000만 원, 채무자 소외인으로 하는 근저당권설정등기" -/
  f3 : w.ownerA = some .debtor
  /-- [s11] 원문: "이 사건 건물 중 (호수 2 생략), (호수 3 생략), (호수 4 생략)에 대하여 채권최고액 2억 8,000만 원, 채무자 소외인으로 하는 근저당권설정등기" -/
  f4 : w.ownerB = some .debtor
  /-- [s11] 원문: "채권최고액 2억 8,000만 원" -/
  f5 : w.maxAmount = some 280000000
  /-- [s10] 원문: "2012. 6. 22. 청구금액을 6억 원으로 하여 소외인 소유 서울 영등포구 (주소 생략)(건물명 생략)(호수 1 생략), (호수 2 생략), (호수 3 생략), (호수 4 생략)(이하 ‘이 사건 건물’이라 한다)에 대한 가압류결정을 받아 가압류등기를 마쳤다" -/
  f6 : w.attachedOn = some 20120622
  /-- [s10] 원문: "청구금액을 6억 원으로 하여" -/
  f7 : w.attachedClaim = some 600000000
  /-- [s11] 원문: "반소원고는 2013. 4. 29. 이 사건 건물 중 (호수 2 생략), (호수 3 생략), (호수 4 생략)에 대하여 채권최고액 2억 8,000만 원, 채무자 소외인으로 하는 근저당권설정등기를 마쳤다" -/
  f8 : w.mortgagedOn = some 20130429

theorem holding (w : World) (hf : Findings w) : ProRata w ∧ ∀ rest c, w.jointClaim = some c → DividendBase w rest (rest * c / (c + 600000000)) := by
  exact ⟨⟨hf.f1, hf.f2, Or.inl ⟨hf.f3, hf.f4⟩⟩, fun _ c hc => ⟨⟨_, _, hf.f6, hf.f8, by decide⟩, c, _, hc, hf.f7, rfl⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true,
    dist := some .simultaneous,
    ownerA := some .debtor,
    ownerB := some .debtor,
    maxAmount := some 280000000,
    attachedOn := some 20120622,
    attachedClaim := some 600000000,
    mortgagedOn := some 20130429 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020다258893-2 — 검증용(사후 검증)

법원의 결론: 경매대가에 비례해 분담한다
[s28] 원문: "반소원고에게 안분된 경매대가 합계액 그대로 반소원고에게 배당할 금액이 되고"

**미증명** (vocab_gap): 법원은 근저당권에 안분된 경매대가 합계가 최고액에 못 미치므로 그 금액이 그대로 배당액이라고 하였다. 세 호수의 매각대금·선순위채권·피담보채권액이 없고, 합계가 최고액보다 적다는 비교와 동순위 안분액, 셋 이상의 목적물을 담을 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "반소원고의 공동근저당권의 목적물인 (호수 2 생략), (호수 3 생략), (호수 4 생략)" -/
  f1 : w.jointLien = some true
  /-- [s26] 원문: "동시배당이 이루어지는 이 사건 경매절차" -/
  f2 : w.dist = some .simultaneous
  /-- [s11] 원문: "이 사건 건물 중 (호수 2 생략), (호수 3 생략), (호수 4 생략)에 대하여 채권최고액 2억 8,000만 원, 채무자 소외인으로 하는 근저당권설정등기" -/
  f3 : w.ownerA = some .debtor
  /-- [s11] 원문: "이 사건 건물 중 (호수 2 생략), (호수 3 생략), (호수 4 생략)에 대하여 채권최고액 2억 8,000만 원, 채무자 소외인으로 하는 근저당권설정등기" -/
  f4 : w.ownerB = some .debtor
  /-- [s11] 원문: "채권최고액 2억 8,000만 원" -/
  f5 : w.maxAmount = some 280000000

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : SameSide w ∧ w.dist = some .simultaneous := by
  exact ⟨Or.inl ⟨hf.f3, hf.f4⟩, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true,
    dist := some .simultaneous,
    ownerA := some .debtor,
    ownerB := some .debtor,
    maxAmount := some 280000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Mortgage.Cases.C2020Da258893
