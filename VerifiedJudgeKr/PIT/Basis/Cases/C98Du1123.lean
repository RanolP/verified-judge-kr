import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2000-02-08 선고 98두1123 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-02-08_98두1123.md` (sha256 `835aa451ed521d85…`).
문장 대장: `docs/pit96/ledger/98두1123.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C98Du1123

namespace I3

/-!
## 쟁점 98두1123-3 — 보정용

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s15] 원문: "이 사건 토지의 기준시가에 의한 양도차익이 실지양도가액을 초과한다는 원고들의 주장을 배척한 것은 옳고"

**미증명** (vocab_gap): 법원이 인정한 사실은 '토지와 건물의 양도가액이 일괄하여 정해졌다'(토지만의 양도가액이 구분되어 정해지지 않았다)는 것이다(s15). World의 transferPrice는 하나의 자산에 대한 실지양도가액이고 법원이 '확인할 수 없다'고 한 구절이 있어야 none으로 둘 수 있는데, 일괄 양도가액과 그 안분을 담는 어휘가 없다(규칙에도 일괄 양도의 안분이 없다). 그래서 ¬ CeilingExceeded w(기준시가 양도차익이 실지양도가액을 넘지 않는다)를 세울 수 없다. 과세관청이 쓴 기준(s8의 '기준시가에 의한 이 사건 토지의 취득가액을 산출한 것'은 원심의 산출을 말할 뿐이다), 신고 내용, 양도일도 판결문에 없어 Lawful w도 세울 수 없다. 기준시가 원칙 시기라는 점만 부분 증명했다(양도일이 없어 '법률 제4803호로 전문 개정되기 전의 것' 표기에 기댄 근사다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제60조" -/
  f1 : w.lawBefore = some 4803
  /-- [s15] 원문: "이 사건 토지 및 건물의 양도시" -/
  f2 : w.asset = .realty
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lawAsOf = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StdEra w := by
  exact ⟨by simp [LawHas, Has, hf.f3, hf.f1], by simp [LawLacks, Lacks, hf.f3, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Basis.Cases.C98Du1123
