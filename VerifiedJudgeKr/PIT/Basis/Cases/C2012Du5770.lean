import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2012-09-27 선고 2012두5770 (양도소득세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2012-09-27_2012두5770.md` (sha256 `09b28583e980dbdd…`).
문장 대장: `docs/pit96/ledger/2012두5770.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2012Du5770

namespace I1

/-!
## 쟁점 2012두5770-1 — 보정용

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s37] 원문: "그 취득 당시의 실지거래가액으로 상속세의 과세표준에 해당하는 개별공시지가에 의하여 평가한 가액을 적용한 이 사건 처분이 적법하다고 본 것은 정당하다"

**미증명** (rule_gap): 쟁점은 상속받은 토지의 취득가액으로 상속개시일 현재의 상속세 및 증여세법상 평가액(개별공시지가)을 '취득 당시의 실지거래가액으로 보는' 구 소득세법 시행령 제163조 제9항이 유효한지, 그 적용이 법 제100조 제1항(양도가액과 취득가액의 기준 일치)에 반하는지다. 규칙에는 상속·증여로 취득한 자산의 취득가액 의제가 없고(rules_notes '규칙에 없는 것'), 이 처분의 기준(양도가액은 실지거래가액, 취득가액은 개별공시지가 평가액을 실지거래가액으로 간주)을 w.assessed의 actual·mixed 가운데 어느 것으로 옮길지가 바로 이 쟁점의 법적 판단이어서 사실로 둘 수 없다. 양도일도 판결문에 없다. 판결문의 법률 표기(제9270호로 개정되기 전의 것)로 새 실지거래가액 원칙 시기라는 점만 부분 증명했다(양도일 없이 Has 표기에 기댄 근사다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [m1] 원문: "구 소득세법(2008. 12. 26. 법률 제9270호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 9270
  /-- [s36] 원문: "이 사건 각 토지의 양도차익을 계산함에 있어서" -/
  f3 : w.asset = .realty

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NewActualEra w := by
  exact Or.inl (by simp [LawHas, Has, hf.f1, hf.f2])

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9270 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C2012Du5770
