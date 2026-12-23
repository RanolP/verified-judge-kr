import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 1986-09-23 선고 85누163 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-23_85누163.md` (sha256 `6a9fe96862ffc206…`).
문장 대장: `docs/pit104/ledger/85누163.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C85Nu163

namespace I1

/-!
## 쟁점 85누163-1 — hold-out(사후 검증)

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s10] 원문: "피고의 이 사건 부과처분은 과세요건을 흠결한 것이어서 위법하다 할 것인 바"

**미증명** (rule_gap): 법원이 처분을 위법하다고 본 이유는 원고들이 정정헌 등에게서 토지 일부를 매수하여 다시 매각한 사실 자체가 없고 동업계약에 따라 토지를 처분해 이익을 분배받았을 뿐이어서 과세요건이 흠결되었다는 것이다(s10). 규칙(Unregistered)은 양도자가 그 자산을 취득해 양도했다는 것을 전제로 등기 여부만 따지므로 이 이유를 담지 못한다. 등기는 정정헌 등 명의로 되어 있었고(s9), 그것이 원고들의 명의신탁 등기라는 인정사실은 없다. s11~s12는 '원심판시에 명의신탁하였다는 표현이 있기는 하나'라고 하며 명의신탁 등기 법리를 덧붙였을 뿐이어서 w.reg = .nominee로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "미등기상태에서 1983.3.25 소외 중앙개발주식회사에 이를 매도하였다고 보아 소득세법 소정의 특별공제를 하지 아니함과 아울러 높은 세율(75/100)을 적용하여 이 사건 과세처분을 한 사실" -/
  f1 : w.applied = .unregistered
  /-- [s9] 원문: "나대지 상태로 1983.3.25 소외 중앙개발주식회사에게 대금 688,522,000원에 매도하고" -/
  f2 : w.transferDate = some 19830325
  /-- [s9] 원문: "나대지 상태로 1983.3.25 소외 중앙개발주식회사에게 대금 688,522,000원에 매도하고" -/
  f3 : w.asset = .realEstate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19830325
    asset := .realEstate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C85Nu163
