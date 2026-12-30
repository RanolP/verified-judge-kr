import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1969-05-27 선고 69다327 (퇴직금)

원문: precedent-kr `민사/대법원/대법원_1969-05-27_69다327.md` (sha256 `7c4cf8e004b68ac4…`).
문장 대장: `docs/shmeet376/ledger/69다327.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C69Da327

namespace I1

/-!
## 쟁점 69다327-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "아무런 심리와 판단이 없이 단지 전술과 같은 판시만으로서 원고의 본소 청구를 기각하였음은 심리미진으로 인한 이유불비의 위법을 면치 못할 것이다"

**미증명** (court_undetermined): 주주총회가 퇴직금 규정을 묵시적으로 승인했다고 볼 사정(재임 중 보수와 종래 퇴직금이 그 규정에 따라 지급되었는지)을 심리하지 않았다는 이유로 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 1953.8.25 피고 회사 상무이사직에 취임한 이래 1964.10.17 동회사의 전무이사직을 사임할 때까지" -/
  f1 : w.office = some .director

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C69Da327
