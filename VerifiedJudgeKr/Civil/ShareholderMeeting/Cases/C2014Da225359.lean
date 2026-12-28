import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2015-07-23 선고 2014다225359 (부당이득금반환등)

원문: precedent-kr `민사/대법원/대법원_2015-07-23_2014다225359.md` (sha256 `02c14dfde9d0e9a2…`).
문장 대장: `docs/shmeet376/ledger/2014다225359.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2014Da225359

namespace I1

/-!
## 쟁점 2014다225359-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "명목상 이사·감사의 보수청구권에 관한 법리를 오해하여 필요한 심리를 하지 않음으로써 판결 결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 명목상 이사·감사의 보수도 제388조의 요건을 갖추어야 한다고 하면서, 정관 규정이나 총회 결의가 있었는지는 심리하도록 파기환송했다. 결의가 없었다는 것은 원고의 주장으로만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고들은 소외 회사의 이사와 감사로 선임되어 그 등기를 마치고" -/
  f1 : w.office = some .director

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2014Da225359
