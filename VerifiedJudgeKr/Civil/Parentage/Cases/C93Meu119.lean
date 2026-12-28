import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1994-05-24 선고 93므119 (친생자관계부존재확인)

원문: precedent-kr `가사/대법원/대법원_1994-05-24_93므119.md` (sha256 `3708aef1fd6a91ff…`).
문장 대장: `docs/parent847/ledger/93므119.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C93Meu119

namespace I1

/-!
## 쟁점 93므119-1 — 보정용

법원의 결론: 제소기간(제척기간)이 지났다
[s91] 원문: "민법 제894조 소정의 6월의 취소기간이 경과함으로써 소멸하였다고 할 것이므로"

**미증명** (rule_gap): 법원은 민법 부칙 제18조에 따라 시행 전 입양의 취소기간을 민법 시행일(1960. 1. 1.)부터 세어 제894조의 6월이 지났다고 했다. 규칙에는 부칙 제18조의 기산점이 없고, 이 사건 소는 입양취소의 소가 아니라 친생자관계부존재확인의 소여서 clockOf가 제894조의 기간을 주지 않는다. 소의 종류를 입양취소로 적으면 사실과 다르다. 옮긴 사실로는 이 확인의 소 자체에 기간 제한이 없다는 것만 나오는데, 이는 이 쟁점(입양취소권의 소멸)에 대한 답이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "망 소외 1과 피고 사이에 친생자관계가 존재하지 않음의 확인을 구하는 이 사건 소송을 제기한 사실" -/
  f1 : w.suit = some .nonParentage
  /-- [s33] 원문: "망 소외 1과 피고 사이에 친생자관계가 존재하지 않음의 확인을 구하는 이 사건 소송을 제기한 사실" -/
  f2 : w.defendant = some .livingParty
  /-- [s32] 원문: "원고가 1990.5.22. 원고 및" -/
  f3 : w.filedFrom = some 19900522 ∧ w.filedBy = some 19900522

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    defendant := some .livingParty
    filedFrom := some 19900522
    filedBy := some 19900522 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C93Meu119
