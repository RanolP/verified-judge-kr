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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "망 소외 1과 피고 사이에 친생자관계가 존재하지 않음의 확인을 구하는 이 사건 소송을 제기한 사실" -/
  f1 : w.suit = some .nonParentage
  /-- [s33] 원문: "망 소외 1과 피고 사이에 친생자관계가 존재하지 않음의 확인을 구하는 이 사건 소송을 제기한 사실" -/
  f2 : w.defendant = some .livingParty
  /-- [s32] 원문: "원고가 1990.5.22. 원고 및" -/
  f3 : w.filedFrom = some 19900522 ∧ w.filedBy = some 19900522
  /-- [s22] 원문: "망 소외 1은 1954.7.29. 원고와" -/
  f4 : w.adoptedOn = some 19540729
  /-- [s62] 원문: "망 소외 1의 양자가 되는데 대하여 그의 부모와 호주의 동의를 얻었음을 인정할 만한 자료를 기록에서 찾아볼 수 없다" -/
  f5 : w.adoptConsentLacking = some true

theorem holding (w : World) (hf : Findings w) : OldAdoptionCancelLapsed w := by
  exact ⟨hf.f5, _, _, hf.f4, by decide, hf.f3.1, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    defendant := some .livingParty
    filedFrom := some 19900522
    filedBy := some 19900522
    adoptedOn := some 19540729
    adoptConsentLacking := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C93Meu119
