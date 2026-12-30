import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2010-12-09 선고 2009다59237 (보수금)

원문: precedent-kr `민사/대법원/대법원_2010-12-09_2009다59237.md` (sha256 `602edf60ef2e98a6…`).
문장 대장: `docs/shmeet376/ledger/2009다59237.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2009Da59237

namespace I1

/-!
## 쟁점 2009다59237-1 — 보정용

법원의 결론: 이 영역의 조문이 아니라 다른 법리로 정해졌다
[s9] 원문: "직무집행의 대가로 받는 보수의 성격을 가진 것이어서 대표이사의 지위를 전제로 지급되는 것으로 봄이 상당하다고 판단하였는바"

**미증명** (rule_gap): 실적급이 직무집행의 대가인 보수라는 성격은 대표이사 지위를 잃은 뒤에도 지급되는지를 정하는 근거로 쓰였을 뿐이고, 제388조의 근거(정관·총회 결의)가 있는지는 판단하지 않았다. 규칙에는 보수가 지위를 전제로 지급되는지에 관한 것이 없다. 나머지 쟁점(지연손해금)은 이 영역이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고와 소외인이 피고 회사의 대표이사로 재직하면서" -/
  f1 : w.office = some .director

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2009Da59237
