import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2004-08-20 선고 2003다20060 (주주총회결의등무효확인)

원문: precedent-kr `민사/대법원/대법원_2004-08-20_2003다20060.md` (sha256 `c20d39ee02991f06…`).
문장 대장: `docs/shmeet376/ledger/2003다20060.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2003Da20060

namespace I1

/-!
## 쟁점 2003다20060-1 — 보정용

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s54] 원문: "정관변경결의는 그 존재를 인정할 수 없고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s54] 원문: "실제 결의를 한 바 없이, 1999. 3. 25. 주주 전원이 참석하여 원심판결 별지 제1목록 기재와 같은 주주총회의 결의를 한 것처럼 허위의 주주총회의사록을 작성한 사실" -/
  f1 : w.held = some false
  /-- [s54] 원문: "1999. 3. 25. 주주 전원이 참석하여 원심판결 별지 제1목록 기재와 같은 주주총회의 결의를 한 것처럼 허위의 주주총회의사록을 작성한 사실" -/
  f2 : w.allAgreed = some false
  /-- [s54] 원문: "별지 제1목록 기재 정관변경결의" -/
  f3 : w.matter = some .charterAmend

theorem holding (w : World) (hf : Findings w) : NonexistGround w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    held := some false
    allAgreed := some false
    matter := some .charterAmend }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2003Da20060
