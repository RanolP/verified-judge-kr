import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2022-07-14 선고 2022다217513 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2022-07-14_2022다217513.md` (sha256 `ae97033a2e322b8b…`).
문장 대장: `docs/shmeet376/ledger/2022다217513.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2022Da217513

namespace I1

/-!
## 쟁점 2022다217513-1 — 검증용(사후 검증)

법원의 결론: 제388조의 근거가 없어 보수를 청구(보유)할 수 없다
[s18] 원문: "이러한 원심의 판단에는 상법 제388조 및 이사의 보수청구권에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

이 판결이 스스로 세운 법리로 증명함: pay_sole_owner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고는 소외 1과 함께 원고 회사의 공동대표이사 겸 사내이사로서" -/
  f1 : w.office = some .director
  /-- [s9] 원문: "원고 회사 정관에서 임원의 보수는 주주총회의 결의로 정한다고 규정하고 있으나" -/
  f2 : w.charterPay = some .absent
  /-- [s9] 원문: "그에 관한 주주총회 결의가 없는 상태로" -/
  f3 : w.meetingPay = some .absent
  /-- [s8] 원문: "각 25% 및 50% 비율의 주식을, 소외 2는 사내이사로서 25% 비율의 주식을 각 소유하고 있다" -/
  f4 : w.soleShareholder = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고 회사로부터 총 4억 1,700만 원을 보수 명목으로 지급받았다" -/
  a1 : w.payForOffice

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PayBarred w := by
  refine ⟨⟨Or.inl hf.f1, ha.a1⟩, ⟨?_, ?_⟩, Or.inl hf.f4⟩
  · exact Or.inl hf.f2
  · exact Or.inl hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director
    charterPay := some .absent
    meetingPay := some .absent
    soleShareholder := some false
    payForOffice := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2022Da217513
