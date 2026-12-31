import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2003-04-25 선고 2001두6586 (부가가치세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-04-25_2001두6586_6593_6609_6616_6623_6630_6647_6654_6661.md` (sha256 `a28a2eeb82b1a55b…`).
문장 대장: `docs/vat6/ledger/2001두6586.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2001Du6586

namespace I2

/-!
## 쟁점 2001두6586-2 — 보정용

법원의 결론: 재화의 공급이 아니다
[s13] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: use_or_consumption
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 단말기" -/
  f1 : w.object = some .movable
  /-- [s9] 원문: "이 사건 대리점과 이동전화제품 공급계약을 체결하여 이 사건 단말기를 공급하여 오다가" -/
  f2 : w.cause = some .sale
  /-- [s12] 원문: "원고가 면세사업인 이동전화사업을 위하여 이 사건 단말기를 할인 판매하였다" -/
  f3 : w.use = some .soldToOthers

theorem holding (w : World) (hf : Findings w) : ¬ SelfSupply w := by
  simp [SelfSupply, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable
    cause := some .sale
    use := some .soldToOthers }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C2001Du6586
