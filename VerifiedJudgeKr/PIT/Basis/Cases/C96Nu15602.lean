import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1997-03-28 선고 96누15602 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-03-28_96누15602.md` (sha256 `359914a9f26ac167…`).
문장 대장: `docs/pit96/ledger/96누15602.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C96Nu15602

namespace I1

/-!
## 쟁점 96누15602-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "변론종결시까지 실지거래가액이 밝혀진 경우에는 실지거래가액에 의하여 과세하여야 한다는 논지는 받아들이기 어렵다"

**미증명** (no_facts): 기준시가 과세의 Lawful w에는 신고 사유가 없다는 점(¬ FilingGround w)이 필요한데, 판결문에는 원고가 신고를 했는지, 기한 안에 증빙서류를 냈는지, 그 증빙으로 실지거래가액이 확인되는지를 인정한 구절이 없다(상고이유를 '제출한 증빙서류에 허위가 있다고 하는 경우이더라도'라는 가정으로 소개하고 법리로 배척했을 뿐이다). 양도일(1991. 6. 26.)도 원고 주장으로만 적혀 있어 전제로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고가 기준시가에 의하여 결정고지한 세액" -/
  f1 : w.assessed = .standard
  /-- [s10] 원문: "이 사건 토지" -/
  f2 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제60조" -/
  f3 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제115조 제1항" -/
  f4 : w.decreeBefore = some 14467

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 96누15602-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "원심으로서는 이를 심리하여 정당세액의 범위를 가렸어야 할 것이다"

**미증명** (court_undetermined): 대법원은 기준시가로 산출한 세액이 실지거래가액에 의한 양도차익을 넘을 수 없다는 법리를 들어, 원고 주장의 취득가액(44,730,000원)·양도가액(57,600,000원)에 따르면 세액이 양도차익을 넘게 되므로 원심이 정당세액의 범위를 심리했어야 한다며 파기환송했다. 실지거래가액은 원고 주장일 뿐 인정되지 않았고 세액 한도 초과 여부의 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고가 기준시가에 의하여 결정고지한 세액" -/
  f1 : w.assessed = .standard
  /-- [s10] 원문: "이 사건 토지" -/
  f2 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제60조" -/
  f3 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제115조 제1항" -/
  f4 : w.decreeBefore = some 14467

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C96Nu15602
