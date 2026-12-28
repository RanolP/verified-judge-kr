import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 1999-11-17 선고 99그53 (회사정리절차개시)

원문: precedent-kr `민사/대법원/대법원_1999-11-17_99그53.md` (sha256 `bb6dc83680b767ee…`).
문장 대장: `docs/rehab152/ledger/99그53.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C99Geu53

namespace I1

/-!
## 쟁점 99그53-1 — 보정용

법원의 결론: 추후 보완신고를 받아들여야 한다
[s10] 원문: "특별항고인이 그 책임질 수 없는 사유로 기간 내에 신고를 하지 못한 경우에 해당한다고 보아 법 제138조에 의하여 그 조사를 위하여 특별기일을 정하였어야 할 것"

**미증명** (other): 순환: 유일한 다툼이 "책임질 수 없는 사유"(noFault)인데, 그 판단을 말하는 구절은 결론 문장(s10)뿐이다. 또 그 사유가 끝난 날(또는 그날부터 1월 안의 신고)과 심리 관계인집회 전의 신고를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "회사정리법(아래에서는 법이라고만 쓴다) 제127조 제1항 소정의 요건을 구비하지 못하여 부적법하다는 이유로 이를 각하하였다" -/
  f1 : w.act = .cra
  /-- [s9] 원문: "이 사건 회사정리절차개시결정은 1998. 8. 17. 이루어지고" -/
  f2 : w.commence = some 19980817
  /-- [s9] 원문: "정리채권 등의 신고기간은 1998. 9. 15.까지로" -/
  f3 : w.filingEnd = some 19980915
  /-- [s7] 원문: "1999. 3. 22.에 한 이 사건 정리채권 추완신고" -/
  f4 : w.filedOn = some 19990322

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    commence := some 19980817
    filingEnd := some 19980915
    filedOn := some 19990322 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C99Geu53
