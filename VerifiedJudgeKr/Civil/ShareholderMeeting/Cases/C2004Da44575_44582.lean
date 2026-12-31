import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2006-01-27 선고 2004다44575_44582 (주주총회결의불발효확인등)

원문: precedent-kr `민사/대법원/대법원_2006-01-27_2004다44575_44582.md` (sha256 `1dabbd0a9c91db4f…`).
원심: 서울고등법원 2004-07-09 선고 2003나55037, precedent-kr `민사/하급심/서울고등법원_2004-07-09_2003나55037.md` (sha256 `91a575afad6f50f0…`).
문장 대장: `docs/shmeet376/ledger/2004다44575_44582.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2004Da44575_44582

namespace I1

/-!
## 쟁점 2004다44575_44582-1 — 보정용

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s11] 원문: "그러한 정관변경을 결의한 주주총회결의 자체의 효력에는 아무런 하자가 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: class_vote_outside
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "제2 정관변경을 내용으로 하는 주주총회결의" -/
  f1 : w.matter = some .charterAmend
  /-- [원심 서울고등법원 2004-07-09 선고 2003나55037 · a100] 원문: "당심 변론종결일까지 피고의 우선주주들로 구성된 종류주주총회의 결의가 없었음은 당사자 사이에 다툼이 없어"
  상급심에서 파기·배척되지 않음: 당사자 사이에 다툼이 없는 사실이고, 대법원도 종류주주총회의 결의가 이루어지지 않은 것을 전제로 판단했다(s11·s12). -/
  f2 : w.classVote = some false
  /-- [s12] 원문: "종류주주총회의 결의가 이루어지지 않은 경우에는 그 정관변경을 결의한 주주총회결의 자체에 절차상의 위법이 있는 때에 해당하는만큼" -/
  f3 : w.alleged = some .noClassVote

theorem holding (w : World) (hf : Findings w) : ClassVoteOutside w := by
  exact ⟨hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    matter := some .charterAmend
    classVote := some false
    alleged := some .noClassVote }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2004Da44575_44582
