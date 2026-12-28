import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1977-11-22 선고 77다1742 (퇴직금)

원문: precedent-kr `민사/대법원/대법원_1977-11-22_77다1742.md` (sha256 `bc670310c147bdbf…`).
문장 대장: `docs/shmeet376/ledger/77다1742.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C77Da1742

namespace I1

/-!
## 쟁점 77다1742-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "상법 388조의 법리를 오해하고 주식회사에 있어서의 이사의 보수청구권 및 피고회사의 임원퇴직위로금규정 2조의 해석을 그릇친 위법사유가 있다"

**미증명** (court_undetermined): 총회의 부지급 결의가 적법하다는 원심의 이유만 파기하고 환송했다. 퇴직위로금의 액이 정관이나 총회 결의로 정해졌는지는 "결정되었다면"이라는 가정으로만 말해 결론을 내지 않았다. 또 이미 정해진 보수청구권을 뒤의 총회 결의로 박탈·감액할 수 없다는 법리는 규칙에 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이사의 퇴직위로금은 이사의 직에서 퇴임한 자에 대하여 그 재직중에 있어서의 직무집행의 대가로써 지급되는 보수의 일종" -/
  a1 : w.payForOffice

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payForOffice := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C77Da1742
