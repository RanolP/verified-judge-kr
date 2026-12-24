import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2008-05-08 선고 2007두4490 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-05-08_2007두4490.md` (sha256 `27c89265ac32b5c4…`).
문장 대장: `docs/pit94/ledger/2007두4490.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C2007Du4490

namespace I1

/-!
## 쟁점 2007두4490-1 — 보정용

법원의 결론: 그 과세는 위법하다
[s10] 원문: "‘주식 등’에 ‘신주인수권’이 포함된 것으로 볼 수 없다고 판단한 것은 정당하고"

**미증명** (no_facts): 신주인수권을 발행한 법인의 상장 여부를 말하는 문장이 없다(s8·s10은 법령과 조문만 말한다). 비상장법인의 신주인수권은 과세대상이므로 상장 여부 없이는 ¬ Taxable을 낼 수 없다. 상장주식 조항의 주식 등에 들지 않는다는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2000. 12. 29. 법률 제6292호로 개정되기 전의 것) 제94조 제3호" -/
  f1 : w.lawBefore = some 6292
  /-- [s10] 원문: "이 사건 신주인수권의 각 양도" -/
  f2 : w.asset = some .preemptiveRight
  /-- [m1] 원문: "구 소득세법 시행령(1999. 12. 31. 대통령령 제16664호로 개정되기 전의 것) 제157조 제4항" -/
  f3 : w.decreeBefore = some 16664

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "신주인수권은 법률적, 경제적으로 주주로서의 권리를 표창하는 주식과 동일한 것으로 보기는 어려우므로" -/
  a1 : ¬ w.sameAsShare

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShareItem w := by
  intro h
  rcases h with h | ⟨_, h | ⟨_, h⟩ | ⟨_, h⟩⟩
  · simp [hf.f2] at h
  · exact ha.a1 h
  · exact h ⟨16664, hf.f3, by omega⟩
  · exact h ⟨6292, hf.f1, by omega⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6292
    asset := some .preemptiveRight
    decreeBefore := some 16664 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.CapitalAsset.Cases.C2007Du4490
