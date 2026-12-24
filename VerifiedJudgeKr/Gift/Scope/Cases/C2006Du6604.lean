import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2007-02-22 선고 2006두6604 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-02-22_2006두6604.md` (sha256 `a0c3f7bde6f39bfa…`).
문장 대장: `docs/gift2/ledger/2006두6604.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2006Du6604

namespace I1

/-!
## 쟁점 2006두6604-1 — 보정용

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s10] 원문: "명의개서 절차를 경료하지 않았다 하여 증여세의 과세요건이 충족되지 않은 것으로 볼 수는 없다"

이 판결이 스스로 세운 법리로 증명함: unregistered_share
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "주식(이하 ‘이 사건 주식’이라 한다)을 원고들에게 증여한 것으로 인정한 원심의 판단은 수긍할 수 있고" -/
  f1 : w.giftContractOnly
  /-- [s9] 원문: "원고들에게 증여한 것으로 인정한 원심의 판단" -/
  f2 : w.grounds = [.civil]

theorem holding (w : World) (hf : Findings w) : Charged w := by
  refine ⟨.civil, by simp [hf.f2], ?_⟩
  exact Or.inr (Or.inr (Or.inr hf.f1))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.civil], giftContractOnly := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006두6604-2 — 보정용

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s11] 원문: "이미 충족된 증여세의 과세요건이 소급하여 소멸된다고 볼 수 없다"

**미증명** (no_facts): 반환일과 증여세 과세표준 신고기한이 판결문에 없다. s11은 "신고기한이 지나서 … 반환받았다고 하더라도"라는 가정형이라 사실로 받지 않았다.
-/

end I2

end VJK.Gift.ScopeLedger.Cases.C2006Du6604
