import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1964-03-31 선고 63다715 (보수금)

원문: precedent-kr `민사/대법원/대법원_1964-03-31_63다715.md` (sha256 `f94c8e743702ac82…`).
문장 대장: `docs/shmeet376/ledger/63다715.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C63Da715

namespace I1

/-!
## 쟁점 63다715-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s6] 원문: "그것만으로 보수지급의특약이 전연없었다고 단정하기는 곤란할 것임에도 불구하고"

**미증명** (court_undetermined): 보수 특약이 없었다고 단정할 수 없다며 채증법칙 위배·이유불비로 파기환송했고, 보수 청구가 되는지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "임시주주총회의 결의에 의하여 상무취체역에 선임되어 상무취체역으로서의 임무에 종사하였고" -/
  f1 : w.office = some .director
  /-- [s6] 원문: "정관이나 주주총회의 결의 또는 주무부장관의 승인에 의한 보수액의 정함이 없었다" -/
  f2 : w.charterPay = some .absent
  /-- [s6] 원문: "정관이나 주주총회의 결의 또는 주무부장관의 승인에 의한 보수액의 정함이 없었다" -/
  f3 : w.meetingPay = some .absent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director
    charterPay := some .absent
    meetingPay := some .absent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C63Da715
