import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1996-12-20 선고 96다39998 (주주총회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_1996-12-20_96다39998.md` (sha256 `f59fa89e926cd6d5…`).
문장 대장: `docs/shmeet376/ledger/96다39998.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C96Da39998

namespace I1

/-!
## 쟁점 96다39998-1 — hold-out(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s15] 원문: "이 사건 주주총회의 결의방법은 신의칙에 반하는 것으로서 현저하게 불공정한 것이라 할 것이다."

**미증명** (other): 순환: 입장 지체와 안건 진행이 현저하게 불공정했는지가 다툰 점이고, "의결권 행사를 불가능하게 하였다"는 구절은 원심을 뒤집은 법원의 평가다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "위 제2호 안건에 대한 원고의 의결권 행사의 기회를 봉쇄한 채 위 안건을 표결하여 가결처리하였으니" -/
  f2 : w.allAgreed = some false
  /-- [s10] 원문: "실제 피고 회사의 주주는 실제 발행주식의 57%를 소유하는 위 소외 1과 발행주식의 43%를 소유하는 원고뿐이며" -/
  f3 : w.soleShareholder = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.unfair → CancelGround w ∧ ¬ Cured w := by
  intro h
  exact ⟨Or.inr (Or.inr (Or.inl h)), not_cured w hf.f2 hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    allAgreed := some false
    soleShareholder := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C96Da39998
