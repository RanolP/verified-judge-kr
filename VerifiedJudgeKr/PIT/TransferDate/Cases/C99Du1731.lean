import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2001-06-15 선고 99두1731 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-06-15_99두1731.md` (sha256 `3bb0c29d61a54d1a…`).
문장 대장: `docs/pit98/ledger/99두1731.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C99Du1731

namespace I4

/-!
## 쟁점 99두1731-4 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s29] 원문: "양도가액의 기준시기에 관하여는 위 소유권이전등기 접수일이라고 본 원심의 조치는 정당하고"

**미증명** (no_facts): 법원은 구 영 제53조 제1항 제2호(대금청산 전 등기)에 따라 등기접수일 1989. 6. 28.을 양도시기로 본 원심을 수긍했다. 제2호를 쓰려면 등기가 대금청산 전이어야 하는데, 잔금을 실제로 청산한 날을 말하는 구절이 없다(약정 잔금지급일 1989. 6. 30.만 있다). s12의 '잔금청산에 앞서 소유권이전등기를 마친 경우에는 등기접수일을 양도시기로 보아'는 원심이 전제한 일반 명제의 꼴이어서 판단 전제 regBeforePay로 받지 않았다. 이를 받고 regIsNominee = false를 적으면 규칙에서 At w .registration이 나온다. 받을지는 사람이 정할 일이다. 처분이 양도시기로 본 날을 말하는 구절은 없다(s8은 피고가 '소유권이전등기일 당시의 기준시가 또는 감정가격'을 양도가액으로 삼았다고만 한다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1989. 12. 30. 법률 제4163호로 개정되기 전의 것) 제27조" -/
  f1 : w.lawBefore = some 4163
  /-- [m1] 원문: "구 소득세법시행령(1989. 12. 30. 대통령령 제12877호로 개정되기 전의 것) 제53조 제1항" -/
  f2 : w.decreeBefore = some 12877
  /-- [s8] 원문: "1989. 4. 22. 주식회사 정인산업(이하 '정인산업'이라고만 한다)과 사이에 이 사건 각 부동산을 원심 첨부 별지 매매내역표 기재 각 금액에 매매하되" -/
  f3 : w.contract = some 19890422
  /-- [s8] 원문: "잔금은 같은 해 6월 30일 각 지급하고" -/
  f4 : w.balanceDue = some 19890630
  /-- [s8] 원문: "같은 해 6월 28일 위 정인산업 앞으로 소유권이전등기를 마친 사실" -/
  f5 : w.reg = some 19890628
  /-- [s29] 원문: "양도가액의 기준시기에 관하여는" -/
  f6 : w.acquisition = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4163
    decreeBefore := some 12877
    contract := some 19890422
    balanceDue := some 19890630
    reg := some 19890628 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.PIT.TransferDate.Cases.C99Du1731
