import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1997-02-28 선고 96누16377 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-02-28_96누16377.md` (sha256 `281a625e35775da4…`).
문장 대장: `docs/pit98/ledger/96누16377.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C96Nu16377

namespace I1

/-!
## 쟁점 96누16377-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s10] 원문: "이와 같은 취지의 원심판단은 정당하고"

**미증명** (no_facts): 판결문은 구 소득세법 제27조가 포괄위임이 아니고 연불조건부매매의 시기를 첫회 부불금 지급일로 정한 구 시행령 제53조 제1항 제3호·제108조가 위헌·위법이 아니라는 법리 판단만 적었다. 이 사건 거래의 계약일, 부불금 지급 횟수·지급일, 인도일, 처분이 전제한 시기를 말하는 구절이 하나도 없어 연불조건(Installment)과 첫회 부불금 지급일을 세울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 개정되기 전의 것) 제27조" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제53조 제1항 제3호" -/
  f2 : w.decreeBefore = some 14083

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14083 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C96Nu16377
