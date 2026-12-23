import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2000-10-13 선고 98두19193 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-10-13_98두19193.md` (sha256 `ebe103b1a002a9fe…`).
문장 대장: `docs/acq10/ledger/98두19193.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C98Du19193

namespace I1

/-!
## 쟁점 98두19193-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s9] 원문: "시가표준액에 의하여 취득세 과세표준을 산정하여야 한다고 판단한 것은 정당하고"

**미증명** (no_facts): 판결문 본문에 처분이 법인장부가액(사실상의 취득가격)을 과세표준으로 삼았다(basis)는 것을 말하는 문장이 없다(s8은 삼을 수 없다는 법리 문장이고, 처분 내용은 판시사항에서만 드러난다). 합병 취득이 제5항 괄호의 무상취득으로 빠진다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1997. 8. 30. 법률 제5406호로 개정되기 전의 것) 제104조 제8호, 제110조 제4호, 제111조 제5항 제3호" -/
  f1 : w.lawBefore = some 5406
  /-- [s9] 원문: "원고가 소외 한양전자계산 주식회사를 흡수합병함에 따라 취득한 이 사건 토지" -/
  f2 : w.cause = some .merger

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldRegime w ∧ Para5Excluded w := by
  exact ⟨by simp [OldRegime, lawOff, hf.f1], Or.inl ⟨by simp [lawOn, hf.f1], gratuitous_of_merger w hf.f2⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5406
    cause := some .merger }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C98Du19193
