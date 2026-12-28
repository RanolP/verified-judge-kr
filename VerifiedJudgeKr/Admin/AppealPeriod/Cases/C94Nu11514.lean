import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1995-09-26 선고 94누11514 (개별토지가격결정취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-09-26_94누11514.md` (sha256 `9f36050f8a940a02…`).
문장 대장: `docs/admappeal27/ledger/94누11514.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C94Nu11514

namespace I1

/-!
## 쟁점 94누11514-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "소정의 청구기간 내에 제기된 것이었는지 여부를 가려 이 사건 소의 적법 여부를 판단하였어야 함에도"

**미증명** (court_undetermined): 재조사청구가 청구기간 안에 있었는지를 법원이 정하지 않고 파기환송했다. 재조사청구가 기간 안의 것이면 그 뒤의 행정심판(1993. 9. 27. 결과 통지와 같은 날 청구)도 적법하다고 조건부로만 말했다(s11).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 1993.7.21. 피고에게 이 사건 토지에 대한 1990년도 개별공시지가가 너무 낮게 책정되었으므로 상향조정하여 달라는 취지의 재조사청구를 하였으나" -/
  f1 : w.docOn = some 19930721
  /-- [s9] 원문: "1990년도 개별공시지가가 너무 낮게 책정되었으므로 상향조정하여 달라는 취지의 재조사청구" -/
  f2 : w.docAsksReview = some true
  /-- [s10] 원문: "처분청을 상대로 지가를 재조사하여 줄 것을 청구하고 있고" -/
  f3 : w.docToAgency = some true
  /-- [s11] 원문: "원고는 1993.9.27. 위 재조사청구에 대한 기각결정을 송달받고 같은 날 행정심판을 청구하였으며" -/
  f4 : w.filed = some 19930927

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docOn := some 19930721
    docAsksReview := some true
    docToAgency := some true
    filed := some 19930927 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C94Nu11514
