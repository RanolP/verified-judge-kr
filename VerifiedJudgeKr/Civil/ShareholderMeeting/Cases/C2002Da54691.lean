import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2002-12-24 선고 2002다54691 (주주총회및이사회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_2002-12-24_2002다54691.md` (sha256 `4321e1f00b2b8ab1…`).
문장 대장: `docs/shmeet376/ledger/2002다54691.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2002Da54691

namespace I1

/-!
## 쟁점 2002다54691-1 — 보정용

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s18] 원문: "2000. 6. 21. 및 2001. 3. 2.의 임시주주총회 결의가 모두 존재하지 아니한다고 판단한 것은, 주주로서의 의결권 대리행사와 주주권 포기 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못을 저지른 것이고"

이 판결이 스스로 세운 법리로 증명함: rights_kept
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고는 실질적인 주주가 소외 1 한 사람인 이른바 1인회사" -/
  f1 : w.soleShareholder = some true
  /-- [s14] 원문: "피고의 1인주주인 소외 1에 의하여 결의가 있었던 것으로 주주총회 의사록이 작성되었으므로" -/
  f2 : w.soleDecided = some true
  /-- [s12] 원문: "소외 1은 2000. 6. 21. 임시주주총회에서" -/
  f3 : w.meetingDate = some 20000621
  /-- [s9] 원문: "소외 1이 향후 7년간 주주권 및 경영권을 포기하고 주식의 매매와 양도 등을 하지 아니하며 원고 1에게 주주로서의 의결권 행사권한을 위임한다는 내용의 합의를 하였다" -/
  f4 : w.waivedByDeal = some true

theorem holding (w : World) (hf : Findings w) : w.special ∨ (Cured w ∧ RightsKept w) := by
  by_cases h : w.special
  · exact Or.inl h
  · exact Or.inr ⟨⟨Or.inr ⟨⟨hf.f1, Or.inr ⟨_, hf.f3, by decide⟩⟩, hf.f2⟩, h⟩, hf.f4, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    soleShareholder := some true
    soleDecided := some true
    meetingDate := some 20000621
    waivedByDeal := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2002Da54691
