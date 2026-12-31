import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2025-11-06 선고 2024다225976 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2025-11-06_2024다225976.md` (sha256 `8eb329a2dcd4dd3f…`).
문장 대장: `docs/rent21/ledger/2024다225976.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2024Da225976

namespace I1

/-!
## 쟁점 2024다225976-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s60] 원문: "원고 1 등이 분양전환 시점에 우선 분양전환 대상의 자격요건을 충족하였는지를 면밀히 판단하였어야 한다"

**미증명** (court_undetermined): 대법원은 입주 당시 입주자모집공고나 임대차계약이 정한 주택소유기준이 무엇인지 더 심리하라고 파기환송했다. 원고 1~6, 9가 그 기준을 갖추었는지 결론을 내지 않았다. 세대원 전원 무주택을 기준으로 본 원심 판단은 파기됐으므로 쓰지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "공공건설임대주택인 ○○○ 아파트" -/
  f1 : w.publicBuilt = some true
  /-- [s18] 원문: "피고는 2020. 12. 18. 순천시장으로부터 이 사건 아파트에 관하여 분양전환승인을 받았는데" -/
  f2 : w.approvalDate = some 20201218
  /-- [s61] 원문: "공공주택 특별법 제50조의3 제1항 제1호 (라)목이 정한 우선 분양전환 자격" -/
  f3 : w.basis = some (.cited .pub2021)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true,
    approvalDate := some 20201218,
    basis := some (.cited .pub2021) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024다225976-2 — 검증용(사후 검증)

법원의 결론: 우선 분양전환 대상자다
[s61] 원문: "원고 8의 우선 분양전환 자격을 인정한 결론은 정당하다"

**미증명** (no_facts): 원고 8의 계속 거주와 분양전환 시점의 주택 소유, 입주 당시의 주택소유기준에 관한 사실이 없고 자격이 있다는 결론만 있다. 선착순 선정에 해당하는지는 피고가 상고이유로 다툰 점이라 이를 전제로 받으면 순환이다. 잔여세대를 임의 분양했다는 사실(s48, s52)만으로 선착순 경로라고 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "공공건설임대주택인 ○○○ 아파트" -/
  f1 : w.publicBuilt = some true
  /-- [s18] 원문: "피고는 2020. 12. 18. 순천시장으로부터 이 사건 아파트에 관하여 분양전환승인을 받았는데" -/
  f2 : w.approvalDate = some 20201218
  /-- [s61] 원문: "공공주택 특별법 제50조의3 제1항 제1호 (라)목이 정한 우선 분양전환 자격" -/
  f3 : w.basis = some (.cited .pub2021)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true,
    approvalDate := some 20201218,
    basis := some (.cited .pub2021) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2024다225976-3 — 검증용(사후 검증)

법원의 결론: 선착순의 방법에 의한 공급이다(남은 세대에 다시 공개모집을 할 필요가 없다)
[s66] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 구 주택공급규칙 제10조 제6항의 ‘선착순의 방법’에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "공공건설임대주택인 ○○○ 아파트" -/
  f1 : w.publicBuilt = some true
  /-- [s48] 원문: "이 사건 입주자모집공고에 따른 특별공급이나 일반공급을 한 후" -/
  f2 : w.openRecruit = some true
  /-- [s48] 원문: "잔여세대에 관하여 임의 분양을 하였다" -/
  f3 : w.leftoverUnit = some true
  /-- [s58] 원문: "잔여세대를 자격제한을 두지 않고 임의로 분양하면서" -/
  f4 : w.openToAll = some true
  /-- [s52] 원문: "별도의 공개모집절차 없이 실시한 임의 분양에 의해 해당 임대주택을 공급받았다" -/
  f5 : w.leftoverCall = some false

theorem holding (w : World) (hf : Findings w) : w.leftoverCall = some false ∧ FirstComeMethod w := by
  exact ⟨hf.f5, hf.f2, hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    openRecruit := some true
    leftoverUnit := some true
    openToAll := some true
    leftoverCall := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2024다225976-4 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s38] 원문: "원고 1 등과 피고 사이에 해당 임대주택에 관하여 분양전환의 합의가 이루어졌다고 볼 개연성이 크다"

**미증명** (rule_gap): 대법원은 우선 분양신청 안내가 청약이고 자격을 갖춘 임차인이 신청하면 합의가 이루어졌다고 볼 개연성이 크다고 하면서 파기환송했다. 규칙의 자격(Eligible)은 인적 자격만 말하고 분양전환 계약의 청약·승낙과 성립은 다루지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "공공건설임대주택인 ○○○ 아파트" -/
  f1 : w.publicBuilt = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.RentalConversion.Cases.C2024Da225976
