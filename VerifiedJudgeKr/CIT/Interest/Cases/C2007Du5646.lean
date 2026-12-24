import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2010-01-14 선고 2007두5646 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-01-14_2007두5646.md` (sha256 `96f76987bd93cbf5…`).
문장 대장: `docs/cit28/ledger/2007두5646.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2007Du5646

namespace I1

/-!
## 쟁점 2007두5646-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s13] 원문: "위와 같은 원심의 사실인정과 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: delayed_collection
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "매매대금을 약정기한 내에 회수하지 아니한" -/
  f1 : w.pay = .uncollected

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "특수관계자인 미국법인" -/
  a1 : w.related
  /-- [s12] 원문: "4년 동안 정당한 사유 없이" -/
  a2 : ¬ w.delayJustified
  /-- [s12] 원문: "업무와 관련 없는 금전의 무상대부" -/
  a3 : ¬ w.businessRelated

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ProvisionalPayment w := by
  exact ⟨ha.a1, by simp [LendingLike, hf.f1, ha.a2], ha.a3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .uncollected
    related := True
    delayJustified := False
    businessRelated := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2007Du5646
