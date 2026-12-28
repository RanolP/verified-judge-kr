import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2023-08-31 선고 2023다220639 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2023-08-31_2023다220639.md` (sha256 `7b3a28fe8356234f…`).
문장 대장: `docs/shmeet376/ledger/2023다220639.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2023Da220639

namespace I1

/-!
## 쟁점 2023다220639-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "이러한 원심의 판단에는 이사의 해임 시 ‘정당한 이유’에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 해임결의 때 있던 사유는 총회가 해임사유로 삼지 않았어도 정당한 이유의 판단에 참작할 수 있다고만 하고, 정당한 이유가 있는지는 환송심에 맡겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 해임결의가 이루어진 피고 회사의 2020. 8. 10. 자 임시주주총회" -/
  f1 : w.meetingDate = some 20200810
  /-- [s8] 원문: "이 사건 해임결의가 이루어진 피고 회사의 2020. 8. 10. 자 임시주주총회" -/
  f2 : w.removedByMeeting = some true
  /-- [s7] 원문: "원고들이 피고 회사의 이사로 재직 중이던" -/
  f3 : w.office = some .director

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "이사의 경업금지의무를 위반한 것" -/
  a1 : w.breach

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20200810
    removedByMeeting := some true
    office := some .director
    breach := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2023Da220639
