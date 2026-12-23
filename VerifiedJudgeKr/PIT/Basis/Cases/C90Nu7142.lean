import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1991-05-28 선고 90누7142 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-05-28_90누7142.md` (sha256 `2a7d456290376899…`).
문장 대장: `docs/pit96/ledger/90누7142.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C90Nu7142

namespace I1

/-!
## 쟁점 90누7142-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "토지거래에 대하여는 이를 지방자치단체와의 거래라 하여 취득가액과 양도가액 모두를 실지거래가액으로 계산한 피고의 과세처분을 정당하다고 판단한 것은 옳다고 할 것이고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1987.4.3. 이 토지와 건물을 일괄하여 대금 13억원에 타에 양도하였고" -/
  f1 : w.transferDate = some 19870403
  /-- [s8] 원문: "원고는 1978.4.18. 서울특별시로부터 서울 성동구 (주소 생략) 대 2903.9평방미터를 금 56,694,400원에 매수한 후" -/
  f2 : w.acqDate = some 19780418
  /-- [s8] 원문: "서울특별시로부터 서울 성동구 (주소 생략) 대 2903.9평방미터를 금 56,694,400원에 매수" -/
  f3 : w.acquiredFrom = .localGov
  /-- [s8] 원문: "대 2903.9평방미터를 금 56,694,400원에 매수" -/
  f4 : w.acqPrice = some 56694400
  /-- [s8] 원문: "대 2903.9평방미터" -/
  f5 : w.asset = .realty
  /-- [s8] 원문: "피고는 이 토지에 대하여는 지방자치단체로부터 취득하였다하여 그 실지취득가액을 취득가액으로, 그 양도가액에 대하여는 건물과의 일괄 양도가액을 토지와 건물의 기준시가의 비율로 안분계산하여 토지에 해당하는 가액을 산출한 다음 이를 양도가액으로 하여 양도차익을 계산하고" -/
  f6 : w.assessed = .actual
  /-- [s10] 원문: "피고가 위 부동산의 실지양도가액을 정함에 있어 토지와 건물을 일괄하여 매도한 양도대금을 위와 같은 기준으로 안분 계산한 것이 정당하다고 본 원심판단은 옳다고 할 것이며" -/
  f7 : ∃ p, w.transferPrice = some p
  /-- [s8] 원문: "이에 대한 양도차익 예정신고를 하면서 토지, 건물 모두에 대하여 기준시가에 의하여 양도차익을 계산하였으나" -/
  f8 : w.prelim = .standard
  /-- [s9] 원문: "위 양도당시에 시행되던 구 소득세법시행령(1989.8.1. 대통령령 제12767호로 개정되기 전의 것, 이하 같다) 제170조 제4항" -/
  f9 : w.decreeBefore = some 12767
  /-- [m1] 원문: "구 소득세법(1990.12.31. 법률 제4281호로 개정되기 전의 것) 제23조 제4항" -/
  f10 : w.lawBefore = some 4281
  /-- [판결문 전체] 해당 표기가 없다. -/
  f11 : w.assessDate = none

theorem holding (w : World) (hf : Findings w) : Lawful w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f5⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f11, hf.f9]⟩
  have hL : DecLacks w 12767 19890801 := by simp [DecLacks, Lacks, hf.f1]
  simp only [Lawful, hf.f6]
  refine Or.inr (Or.inr ⟨hS, Or.inr ⟨⟨.public hB hL (Or.inl ⟨by simp [hf.f3], 56694400, hf.f4⟩), fun _ => ⟨hf.f7, 56694400, hf.f4⟩⟩, ?_⟩⟩)
  intro ⟨_, h, _⟩
  simp [DecHas, Has, hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19870403
    acqDate := some 19780418
    acquiredFrom := .localGov
    acqPrice := some 56694400
    transferPrice := some 1
    prelim := .standard
    assessed := .actual
    decreeBefore := some 12767
    lawBefore := some 4281 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C90Nu7142
