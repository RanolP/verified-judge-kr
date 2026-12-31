import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2007-06-28 선고 2006다62362 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_2007-06-28_2006다62362.md` (sha256 `6246028be3e2f82a…`).
문장 대장: `docs/shmeet376/ledger/2006다62362.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2006Da62362

namespace I1

/-!
## 쟁점 2006다62362-1 — 보정용

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s11] 원문: "제2호 내지 제6호 의안에 관한 결의는 소집절차상 하자가 있는 주주총회에서 이루어진 결의로서 취소사유가 있다고 판단하고"

이 판결이 스스로 세운 법리로 증명함: acting_convenes
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고의 대표이사 직무대행자가 상무에 속하지 아니한 사항이 포함된 내용을 안건으로 하여 정기주주총회를 소집함에 있어" -/
  f1 : w.convenedByActing = some true
  /-- [s11] 원문: "법원의 허가를 받았다고 인정할 수 있는 아무런 증거가 없으므로" -/
  f2 : w.courtLeave = some false
  /-- [s11] 원문: "새로운 이사 선임안" -/
  f3 : w.matter = some .directorElection

theorem holding (w : World) (hf : Findings w) : w.special ∨ CancelGround w := by
  by_cases h : w.special
  · exact Or.inl h
  · exact Or.inr (Or.inl (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨hf.f1, hf.f2, h, Or.inl hf.f3⟩)))))))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    convenedByActing := some true
    courtLeave := some false
    matter := some .directorElection }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2006Da62362
