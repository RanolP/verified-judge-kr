import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1978-11-14 선고 78다1269 (주주총회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_1978-11-14_78다1269.md` (sha256 `6af211d177d6fc30…`).
문장 대장: `docs/shmeet376/ledger/78다1269.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C78Da1269

namespace I1

/-!
## 쟁점 78다1269-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "심리미진 나아가 이유불비의 위법이 아니면 주주총회성립에 관한 법리를 오해한 위법이 있다 할 것이므로"

**미증명** (court_undetermined): 대부분의 주주에게 통지하지 않았는지를 더 심리하라며 파기환송했다. 결의의 부존재 여부는 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원심도 본건 총회당시 원시주주로서 원고 이광세" -/
  f1 : w.plaintiff = some .shareholder

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    plaintiff := some .shareholder }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C78Da1269
