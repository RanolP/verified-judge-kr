import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1983-07-12 선고 83누78 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-07-12_83누78.md` (sha256 `5058dc8a0e59f1f0…`).
원심: 서울고등법원 1983-01-27 선고 82구592, precedent-kr `세무/하급심/서울고등법원_1983-01-27_82구592.md` (sha256 `249f1890d2bd4daa…`).
문장 대장: `docs/pit98/ledger/83누78.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C83Nu78

namespace I1

/-!
## 쟁점 83누78-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s11] 원문: "계약금 이외의 금원인 잔금의 지급일을 그 양도시기로 보아야 한다고 판시한 조치는 정당하고"

**미증명** (rule_gap): 원심에서 계약일(1979. 5. 2.), 잔금 지급약정일(1979. 12. 31., a8), 처분이 본 양도일(1979. 6. 1.)을 확인했다. 다툼은 중도금 약정이 없을 때 구 법 제27조 제3항의 30일 의제 대신 잔금 지급일이 시기가 되는지이다. 약정일을 firstPartDue(계약금 외 대가의 일부를 영수할 날)로 적으면 Unlawful w가 나오지만, '중도금 약정이 없으면 잔금이 그 일부'라는 답을 필드 배정으로 정하는 것이어서 옮기지 않았다. 규칙은 30일 의제를 옮기지 않아 반대 결론을 낼 수도 없다. 실제 영수일을 말하는 구절은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s11] 원문: "잔금의 지급일을 그 양도시기로 보아야 한다" -/
  f3 : w.acquisition = false
  /-- [원심 서울고등법원 1983-01-27 선고 82구592 · a8] 원문: "원고는 1979.5.2. 주택건축용지로 소외 주식회사 삼신 주택에게"
  상급심에서 파기·배척되지 않음: 원심 인정사실이고 상고는 소득세법 제27조 제3항의 적용 여부만 다투었으며 기각됨(s13-s14) -/
  f4 : w.contract = some 19790502
  /-- [원심 서울고등법원 1983-01-27 선고 82구592 · a12] 원문: "같은해 6.1.을 그 양도일로 보아야 하고"
  상급심에서 파기·배척되지 않음: 처분의 내용에 관한 원심 인정사실(a14 "인정할 수 있고 달리 반증없다") -/
  f5 : w.premise = some (.on 19790601)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contract := some 19790502
    premise := some (.on 19790601) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C83Nu78
