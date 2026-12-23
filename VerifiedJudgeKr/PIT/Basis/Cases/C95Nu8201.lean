import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1996-12-23 선고 95누8201 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-12-23_95누8201.md` (sha256 `54b45d7c64e3c73e…`).
문장 대장: `docs/pit96/ledger/95누8201.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C95Nu8201

namespace I1

/-!
## 쟁점 95누8201-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "위 각 규정이 조세법률주의를 규정한 헌법 제59조, 조세평등주의를 규정한 헌법 제11조 및 재산권보장을 규정한 헌법 제23조에 위반된다고 볼 수는 없다"

**미증명** (rule_gap): 쟁점은 기준시가 원칙 규정과 구 시행령 제170조 제4항 제3호(증빙 제출시기 제한)가 헌법과 모법의 위임범위에 어긋나는지이다. 규칙은 조문의 효력(위헌·무효 여부)을 다루지 않는다. 이 사건의 거래·신고·처분 사실도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제23조 제4항 제1호" -/
  f1 : w.lawBefore = some 4661
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f2 : w.decreeBefore = some 14083

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4661
    decreeBefore := some 14083 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 95누8201-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s15] 원문: "이와 같은 취지의 원심판단은 정당하고"

**미증명** (no_facts): 법원은 신고가 없거나 신고 때 증빙서류 제출이 없으면 기준시가에 의하고 확정신고기간이 지난 뒤에는 실지거래가액이 확인되어도 실지거래가액에 의할 수 없다는 법리와 원심판단이 정당하다는 결론만 적었다. 이 사건의 양도일, 자산, 신고 여부, 증빙 제출 시기, 과세관청이 쓴 기준을 인정하는 구절이 판결문에 없어 ¬ FilingGround w도 Lawful w도 세울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제23조 제4항 제1호" -/
  f1 : w.lawBefore = some 4661
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f2 : w.decreeBefore = some 14083

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4661
    decreeBefore := some 14083 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C95Nu8201
