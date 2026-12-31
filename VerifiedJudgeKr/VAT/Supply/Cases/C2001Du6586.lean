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

**미증명** (rule_gap): 다툼은 할인 판매한 할인액 상당의 재화 가치를 면세사업에 직접 사용·소비한 것인지다. '판매는 직접 사용·소비가 아니다'를 용도 값에 담으면 답이 값의 정의에 숨는다. 할인 판매가 자가공급이 아님을 사실에서 끌어내는 조문·규칙이 없다. 2027-01 규칙 추가에서 증명했다가 검토에서 내렸다: 용도 값(판매)을 새로 두면 '면세사업에 쓴 것이 아니다'라는 답이 값의 배타성에 숨는다. 사용·소비의 뜻(s12)은 규칙에서 아무 일도 하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 단말기" -/
  f1 : w.object = some .movable
  /-- [s9] 원문: "이 사건 대리점과 이동전화제품 공급계약을 체결하여 이 사건 단말기를 공급하여 오다가" -/
  f2 : w.cause = some .sale

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable
    cause := some .sale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C2001Du6586
