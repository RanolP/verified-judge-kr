import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2004-08-16 선고 2003다9636 (주주총회결의등무효확인)

원문: precedent-kr `민사/대법원/대법원_2004-08-16_2003다9636.md` (sha256 `0588bdef19b636ec…`).
문장 대장: `docs/shmeet376/ledger/2003다9636.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2003Da9636

namespace I1

/-!
## 쟁점 2003다9636-1 — 보정용

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s29] 원문: "정관변경결의는 그 존재를 인정할 수 없고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "실제 결의를 한 바 없이, 1999. 3. 30. 마치 주주 전원이 참석하여 원심판결 별지 제1목록 기재와 같은 주주총회의 결의를 한 것처럼 허위의 주주총회 의사록을 작성한 사실" -/
  f1 : w.held = some false
  /-- [s29] 원문: "원심판결 별지 제1목록 기재 정관변경결의" -/
  f2 : w.matter = some .charterAmend

theorem holding (w : World) (hf : Findings w) : NonexistGround w := by
  have _ := hf.f2
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    held := some false
    matter := some .charterAmend }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003다9636-2 — 보정용

법원의 결론: 결의를 다투는 소가 적법하다(기간·적격·이익)
[s29] 원문: "원고의 이 사건 정관변경결의부존재확인 청구는 그 확인의 이익도 있다"

**미증명** (rule_gap): 규칙의 소의 이익은 임원 선임 결의에서 임원이 물러나고 후임이 뽑힌 경우만 다룬다. 정관변경결의의 외관이 남아 있어 확인의 이익이 있다는 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "원심판결 별지 제1목록 기재 정관변경결의" -/
  f1 : w.matter = some .charterAmend

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    matter := some .charterAmend }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2003Da9636
