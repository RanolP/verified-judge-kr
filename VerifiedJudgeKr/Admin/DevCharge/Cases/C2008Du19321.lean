import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2009-03-12 선고 2008두19321 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2009-03-12_2008두19321.md` (sha256 `753c3421aef4f5ef…`).
문장 대장: `docs/devcharge5/ledger/2008두19321.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2008Du19321

namespace I1

/-!
## 쟁점 2008두19321-1 — 보정용

법원의 결론: 처분의 상대방이 납부 의무자다
[s11] 원문: "이 사건 개발사업에 관한 개발부담금의 납부의무가 원고에게 있다고 본 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 2005. 7. 12. 그 앞으로 공장설립승인 명의를 변경한 후, 이 사건 토지 위에 공장을 신축하는 공사를 마치고 2005. 12. 9. 사용승인을 받은 사실" -/
  f1 : w.position = some .successor
  /-- [s9] 원문: ""준공 후 개발부담금은 매수인이 부담한다"고 약정한 사실" -/
  f2 : w.levyDeal = some true
  /-- [s9] 원문: "원고는 2005. 5. 9. 소외 1 주식회사로부터 이 사건 토지를 대금 17억 5,480만 원에 매수하면서" -/
  f3 : w.dealImpossible = some false

theorem holding (w : World) (hf : Findings w) : SuccessorBound w := by
  exact ⟨hf.f1, hf.f2, by simp [hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .successor
    levyDeal := some true
    dealImpossible := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2008Du19321
