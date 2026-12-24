import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2007-11-29 선고 2005두9552 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-11-29_2005두9552.md` (sha256 `a1c9217fbd071c2c…`).
문장 대장: `docs/cit28/ledger/2005두9552.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2005Du9552

namespace I1

/-!
## 쟁점 2005두9552-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s20] 원문: "제18조의3 제2항 제1호에서 정한 ‘다른 법인의 주식’에 해당한다"

이 판결이 스스로 세운 법리로 증명함: bonus_share
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "1995. 1. 1. 자산재평가법에 의하여 이를 57억 9천만 원으로 재평가한 사실" -/
  f1 : w.bookValue = some 5790000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "원고가 보유하던 엘지칼텍스 주식회사의 위 무상주" -/
  a1 : w.beneficialOwner

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CountedShare w := by
  exact ⟨ha.a1, Or.inl ⟨5790000000, hf.f1, by omega⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bookValue := some 5790000000
    beneficialOwner := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2005Du9552
