import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1995-04-14 선고 94누11934 (이주자택지공급변경결정처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-04-14_94누11934.md` (sha256 `8a91504957db09f1…`).
문장 대장: `docs/admappeal27/ledger/94누11934.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C94Nu11934

namespace I1

/-!
## 쟁점 94누11934-1 — 보정용

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s12] 원문: "그 심판청구는 이 사건 처분이 있은 날로부터 3월이 지난 후에 제기된 것임이 역수상 명백하므로 적법한 행정심판의 청구라고 보기 어렵다"

**미증명** (no_facts): 있은 날부터 3월의 말일(1992. 4. 15.)과 청구일(4. 25.)이 10일 차이다. 규칙은 이어지는 휴일을 10일까지 허용하므로 말일이 휴일이 아니었다는 사실이 있어야 하는데 판결문은 "역수상 명백"이라고만 하고 휴일을 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고가 1992.1.15.자로 원고에 대하여 이 사건 처분을 함에 있어서" -/
  f1 : w.acted = some 19920115
  /-- [s8] 원문: "이 사건 처분을 함에 있어서 행정심판청구기간 등을 알리지 아니한 사실" -/
  f2 : w.notice = some .missing
  /-- [s8] 원문: "행정처분의 상대방인 원고" -/
  f3 : w.thirdParty = some false
  /-- [s8] 원문: "원고가 1992.4.25. 그의 처를 통하여" -/
  f4 : w.docOn = some 19920425
  /-- [s8] 원문: "심판청구의 취지 및 이유, 행정처분의 상대방인 원고의 이름 등을 알아볼 수 있도록 기재한 것으로 보이는 민원서" -/
  f5 : w.docAsksReview = some true
  /-- [s8] 원문: "민원서를 피고에게 제출한 사실" -/
  f6 : w.docToAgency = some true
  /-- [s12] 원문: "처분이 있은 날로부터 3월" -/
  f7 : w.actedMonths = some 3

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.restDays = 0 → PastPeriod w := by
  intro hr
  exact ⟨19920425, Or.inr (Or.inl ⟨hf.f4, hf.f5, Or.inl hf.f6⟩), Or.inr ⟨19920115, hf.f1, Or.inr ⟨3, hf.f7, not_within_of_noRest w hr (by decide)⟩⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acted := some 19920115
    notice := some .missing
    thirdParty := some false
    docOn := some 19920425
    docAsksReview := some true
    docToAgency := some true
    actedMonths := some 3 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C94Nu11934
