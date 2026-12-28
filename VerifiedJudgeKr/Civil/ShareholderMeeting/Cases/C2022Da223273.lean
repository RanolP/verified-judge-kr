import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2022-07-28 선고 2022다223273 (퇴직금등청구의소)

원문: precedent-kr `민사/대법원/대법원_2022-07-28_2022다223273.md` (sha256 `235b8011ce5ec1b1…`).
문장 대장: `docs/shmeet376/ledger/2022다223273.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2022Da223273

namespace I1

/-!
## 쟁점 2022다223273-1 — 검증용(사후 검증)

법원의 결론: 보수 청구(보유)가 제388조로 막히지 않는다
[s13] 원문: "퇴직한 이사에 대하여 정관에 구체적으로 정한 하한의 범위 안에서의 퇴직금의 지급을 거절할 수는 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "③ 전항의 퇴직금은 최소 근로기준법에서 규정되어 있는 금액 이상으로 한다.”라고 규정하고 있는데" -/
  f1 : w.charterPay = some .fixed
  /-- [s11] 원문: "현재까지 피고 회사 주주총회에서 원고의 퇴직금에 관하여 결의를 하지 않은 사실" -/
  f2 : w.meetingPay = some .absent

theorem holding (w : World) (hf : Findings w) : PayFixed w := by
  have _ := hf.f2
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charterPay := some .fixed
    meetingPay := some .absent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2022Da223273
