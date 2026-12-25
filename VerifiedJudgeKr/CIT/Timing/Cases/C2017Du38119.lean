import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2017-09-12 선고 2017두38119 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-09-12_2017두38119.md` (sha256 `402be3b5022d3ee4…`).
문장 대장: `docs/cit40/ledger/2017두38119.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2017Du38119

namespace I1

/-!
## 쟁점 2017두38119-1 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (no_facts): 작업진행률 건의 후발적 해제(Voided)는 문제된 사업연도 개시일이 2012. 1. 1. 전이어야 하는데 2009·2010 사업연도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "작업진행률과 분양률을 기준으로 2008 사업연도 내지 2010 사업연도 법인세를 신고·납부하였다" -/
  f1 : w.item = Item.progress
  /-- [s24] 원문: "2013. 12.부터 2014년까지 드림리츠에 대한 대출금 채권을 보전하기 위하여 드림리츠를 대위하여 전체 분양세대 중 잔금을 미납하고 있던 1,281세대에 대한 분양계약을 해제하였다" -/
  f2 : ∃ c, w.cancelled = some c

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.progress
    cancelled := some 20131231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2017Du38119
