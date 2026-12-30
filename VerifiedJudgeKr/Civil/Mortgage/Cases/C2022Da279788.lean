import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2025-06-12 선고 2022다279788 (손해배상(국))

원문: precedent-kr `민사/대법원/대법원_2025-06-12_2022다279788.md` (sha256 `2fdf66eb0b2fe1cc…`).
문장 대장: `docs/mort360/ledger/2022다279788.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2022Da279788

namespace I1

/-!
## 쟁점 2022다279788-1 — 검증용(사후 검증)

법원의 결론: 물상대위의 대상이다
[s33] 원문: "물상대위권을 행사하여 그 대금으로부터 우선변제를 받을 수 있는 권리를 계속 보유하고 있었다"

**미증명** (vocab_gap): 등록이 직권말소된 자동차의 차체가 저당권의 실질적 대위물이라는 판단이다. Fund는 금전·청구권만 담고 차체와 자동차등록 말소를 옮길 말이 없다. 목록 밖 대상으로 두고 가치 변형물이라는 평가(otherFundCovered)를 받으면 다툰 결론 자체여서 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 각 대출채권을 담보하기 위해 2015. 11. 11. 소외 회사 소유이던 (차량번호 1 생략) 자동차에 대해 채권가액 9,800만 원의 저당권을" -/
  f1 : w.kind = some .ordinary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .ordinary }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022다279788-2 — 검증용(사후 검증)

법원의 결론: 물상대위로 우선변제를 받지 못한다
[s34] 원문: "그때에 저당권자인 원고로서는 저당권을 상실하는 손해를 입게 되었다고 봄이 타당하다"

**미증명** (rule_gap): 제3자 명의의 신규등록으로 자동차가 설정자의 재산에서 벗어나 저당권을 잃는다는 판단이다. 규칙의 SubrogationLost는 지급·배당요구 종기와 행사 시기만 다루고, 대위물이 제3자에게 귀속되어 권리를 잃는 경우와 자동차등록을 다루지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 각 대출채권을 담보하기 위해 2015. 11. 11. 소외 회사 소유이던 (차량번호 1 생략) 자동차에 대해 채권가액 9,800만 원의 저당권을" -/
  f1 : w.kind = some .ordinary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .ordinary }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Mortgage.Cases.C2022Da279788
