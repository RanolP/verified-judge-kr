import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2007-03-29 선고 2006도9307 (업무방해·상해·폭력행위등처벌에관한법률위반(야간·공동상해)·폭력행위등처벌에관한법률위반(야간·공동퇴거불응)〕)

원문: precedent-kr `형사/대법원/대법원_2007-03-29_2006도9307.md` (sha256 `47bc759aafb47ed7…`).
문장 대장: `docs/cba32/ledger/2006도9307.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2006Do9307

namespace I1

/-!
## 쟁점 2006도9307-1 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하지 않아 점거·출입이 죄가 되지 않는다
[s34] 원문: "퇴거불응죄가 성립한다고 할 수 없다고 판단하여"

**미증명** (other): 순환: 직장폐쇄가 방어수단으로 상당한지(w.defensive)가 검사의 상고이유로 다툰 점이고, 법원은 제반 사정을 종합해 정당성이 없다고 평가했다. 이 평가를 전제로 받으면 결론을 받는 것과 같다. 쟁의행위의 목적·수단, 매출액 감소 정도, 회사의 교섭태도는 판결문에 내용 없이 항목만 나온다. 평소 출입이 통제되지 않은 로비를 점거하던 중 퇴거 요구에 응하지 않았다는 사실만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "평소 출입이 통제되지 아니한 로비를 점거하던 중" -/
  f1 : w.entryLawful = some true
  /-- [s34] 원문: "위 회사 측의 퇴거 요구" -/
  f2 : w.evictionAsked = some true
  /-- [s34] 원문: "퇴거 요구에 불응하였다고" -/
  f3 : w.stayed = some true
  /-- [s34] 원문: "위 회사 구내의 장소로서 평소 출입이 통제되지 아니한 로비" -/
  f4 : w.place = some .workplace

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    entryLawful := some true
    evictionAsked := some true
    stayed := some true
    place := some .workplace }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2006Do9307
