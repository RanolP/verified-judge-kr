import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2016-03-10 선고 2014다231965 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2016-03-10_2014다231965.md` (sha256 `ff96c187e2cd00ac…`).
원심: 수원지방법원 2014-10-31 선고 2014나9202, precedent-kr `민사/하급심/수원지방법원_2014-10-31_2014나9202.md` (sha256 `5211097ff818a8ab…`).
문장 대장: `docs/mort360/ledger/2014다231965.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2014Da231965

namespace I1

/-!
## 쟁점 2014다231965-1 — 검증용(사후 검증)

법원의 결론: 채무자 소유 부동산의 대가에서 먼저 배당한다
[s15] 원문: "만족되지 못한 부분에 한하여 물상보증인인 소외 1 지분의 경매대가에서 추가로 배당하여야 한다고 판단한 것은 위 법리에 따른 것으로서 정당하다"

이 판결이 스스로 세운 법리로 증명함: mixed_guarantor, mixed_owner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "채무자인 소외 2 지분" -/
  f1 : w.ownerA = some .debtor
  /-- [원심 수원지방법원 2014-10-31 선고 2014나9202 · a30] 원문: "피고 은행 명의 근저당권의 채무자는 소외 2 단독이고, 근저당권설정자만이 소외 1과 소외 2 2인인 사실이 인정될 뿐"
  상급심이 수긍함: [s16] "물상보증의 성립에 관한 법리를 오해하거나, 대법원판례를 위반하거나, 필요한 심리를 다하지 아니한 위법이 없다" -/
  f2 : w.ownerB = some .surety
  /-- [s15] 원문: "피고 명의 근저당권" -/
  f3 : w.kind = some .keun
  /-- [원심 수원지방법원 2014-10-31 선고 2014나9202 · a18] 원문: "소외 2에 대한 대출금 채무를 담보하기 위하여 이 사건 각 부동산에 관하여 같은 날 피고 은행 명의로 채권최고액 390,000,000원의 근저당권설정등기를 경료받았고"
  상급심이 수긍함: [s15] "추가로 배당하여야 한다고 판단한 것은 위 법리에 따른 것으로서 정당하다" -/
  f4 : w.jointLien = some true
  /-- [원심 수원지방법원 2014-10-31 선고 2014나9202 · a20] 원문: "이 사건 경매절차에서 이 사건 각 부동산은 매각대금 1,355,500,000원에 매각되었고, 집행법원은 2013. 4. 23. 실제 배당할 금액 1,347,484,483원 중"
  상급심이 수긍함: [s15] "추가로 배당하여야 한다고 판단한 것은 위 법리에 따른 것으로서 정당하다" -/
  f5 : w.dist = some .simultaneous

theorem holding (w : World) (hf : Findings w) : DebtorFirst w ∧ ¬ ProRata w := by
  exact ⟨⟨hf.f4, hf.f5, hf.f1, hf.f2⟩, not_proRata_of_mixed (Or.inl ⟨hf.f1, hf.f2⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ownerA := some .debtor
    ownerB := some .surety
    kind := some .keun
    jointLien := some true
    dist := some .simultaneous }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2014Da231965
