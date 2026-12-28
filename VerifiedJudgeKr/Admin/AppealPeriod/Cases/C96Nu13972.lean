import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1998-02-27 선고 96누13972 (개별토지가격결정처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1998-02-27_96누13972.md` (sha256 `242f72a591fc29de…`).
문장 대장: `docs/admappeal27/ledger/96누13972.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C96Nu13972

namespace I1

/-!
## 쟁점 96누13972-1 — 검증용(사후 검증)

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s10] 원문: "위 재조정신청은 재조사 및 행정심판청구기간을 도과하여 부적법하고"

**미증명** (other): 순환: 180일이 지난 것은 날짜에서 나오지만, 공고를 알지 못하였다는 것이 정당한 사유인지가 법원이 판단한 점이어서 `¬ w.justCause`를 전제로 받으면 결론을 받는 것이 된다. 또 `Late`와 `PastPeriod`는 심판청구서라는 이름으로 낸 날(filed)만 보는데, 이 사건의 서면은 재조정신청이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 지가결정이라 한다)이 공고된 1994. 6. 30.로부터 180일이 경과한 이후" -/
  f1 : w.acted = some 19940630
  /-- [s10] 원문: "1995. 1. 10.에야 비로소 피고 성남시 중원구청장(이하 피고 구청장이라 한다)에게" -/
  f2 : w.docOn = some 19950110
  /-- [s10] 원문: "이 사건 지가결정에 대한 재조사 또는 행정심판의 일환으로 그 가액을 재조정하여 달라는 신청을 하였다는 사실을 인정" -/
  f3 : w.docAsksReview = some true
  /-- [s10] 원문: "피고 성남시 중원구청장(이하 피고 구청장이라 한다)에게" -/
  f4 : w.docToAgency = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.actedMonths = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ f, FiledOn w f ∧ PastActed w f := by
  exact ⟨19950110, Or.inr (Or.inl ⟨hf.f2, hf.f3, Or.inl hf.f4⟩), 19940630, hf.f1, Or.inl ⟨hf.f5, not_within_of w (by decide)⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acted := some 19940630
    docOn := some 19950110
    docAsksReview := some true
    docToAgency := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C96Nu13972
