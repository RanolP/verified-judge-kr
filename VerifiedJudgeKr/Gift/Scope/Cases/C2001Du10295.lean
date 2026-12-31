import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2002-03-26 선고 2001두10295 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-03-26_2001두10295.md` (sha256 `434f8c3d870e6469…`).
문장 대장: `docs/gift2/ledger/2001두10295.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2001Du10295

namespace I1

/-!
## 쟁점 2001두10295-1 — 보정용

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s7] 원문: "증여세의 부과대상이 되므로, 피고가 소외 1에 대하여 증여세를 부과한 것은 정당하다고 판단한 것은 옳고"

이 판결이 스스로 세운 법리로 증명함: return_after_year
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1992. 12. 31. 증여받은" -/
  f1 : w.receivedDate = 19921231
  /-- [s7] 원문: "1996. 7. 8. 반환하였고" -/
  f2 : w.returnedDate = some 19960708
  /-- [s7] 원문: "제29조의2 제1항, 제4항, 제5항의 규정에 따라 증여세의 부과대상이 되므로" -/
  f3 : w.grounds = [.civil]
  /-- [s7] 원문: "소외 1로부터 1992. 12. 31. 증여받은 이 사건 임야를 그로부터 1년 이상 경과한 1996. 7. 8. 반환하였고" -/
  f4 : w.freeTitle

theorem holding (w : World) (hf : Findings w) : Charged w ∧ ¬ ReturnReliefPossible w := by
  refine ⟨⟨.civil, by simp [hf.f3], Or.inl hf.f4⟩, ?_⟩
  rintro ⟨_, _, d, hd, hle⟩
  rw [hf.f2] at hd
  cases hd
  rw [hf.f1] at hle
  exact absurd hle (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    receivedDate := 19921231, returnedDate := some 19960708, grounds := [.civil], freeTitle := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C2001Du10295
