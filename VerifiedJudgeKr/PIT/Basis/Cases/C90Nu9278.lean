import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1991-06-11 선고 90누9278 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-06-11_90누9278.md` (sha256 `8f7255e5b8f7da6b…`).
문장 대장: `docs/pit96/ledger/90누9278.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C90Nu9278

namespace I1

/-!
## 쟁점 90누9278-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s8] 원문: "정부가 양도가액과 취득가액을 모두 실지거래가액에 의하여 다시 계산한 양도차익에 따라 과세표준과 세액을 갱정할 수 있다고 보아야 할 것이므로"

**미증명** (no_facts): 판결문(이유)은 법리만 말하고 이 사건의 인정사실을 적지 않았다. 피고가 양쪽 실지거래가액으로 경정했다는 구절(w.assessed), 거래 상대방이 법인 등이라는 구절, 취득·양도 실지거래가액이 확인되었다는 구절, 양도일이 모두 없다(s8은 '…한 경우에는 …갱정할 수 있다'는 일반론이다). 판결문의 법령 표기만으로 구 시행령 제170조 제4항 제1호가 있던 시기라는 점만 부분 증명했다(양도일이 없어 '개정되기 전의 것' 표기를 직전 판으로 읽는 근사에 기댄다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1990.12.31. 법률 제4281호로 개정되기 전의 소득세법 제23조 제4항" -/
  f1 : w.lawBefore = some 4281
  /-- [s8] 원문: "1989.8.1. 대통령령 제12767호로 개정되기 전의 같은법시행령 제170조 제1항, 제4항" -/
  f2 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.assessDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EraB w ∧ DecLacks w 12767 19890801 := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f3, hf.f1], by simp [LawLacks, Lacks, hf.f3, hf.f1],
    Or.inr (Or.inr (by simp [LawLacks, Lacks, hf.f3, hf.f1]))⟩
  exact ⟨⟨hS, by simp [Dec1996Off, Lacks, hf.f4, hf.f2]⟩, by simp [DecLacks, Lacks, hf.f3, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4281
    decreeBefore := some 12767 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C90Nu9278
