import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2024-12-12 선고 2024다266113 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2024-12-12_2024다266113.md` (sha256 `63d4f0870ac8b086…`).
문장 대장: `docs/corpnull429/ledger/2024다266113.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2024Da266113

namespace I1

/-!
## 쟁점 2024다266113-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s37] 원문: "점유개정의 방식으로 인도받음으로써 이 사건 전부명령의 효력발생일 이전에 적법하게 양도담보권을 취득하였는지 여부에 관하여 심리하여 판단하였어야 한다"

**미증명** (court_undetermined): 대법원은 점유개정의 방식으로 주권이 교부되었다고 볼 여지가 있다고만 하고, 전부명령의 효력발생일 전에 교부가 있었는지를 더 심리하라며 파기환송했다. 주권 교부(delivered)의 유무를 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "소외 3은 그 무렵 실물 주권을 소외 1 회사에 교부하였다" -/
  f1 : w.certIssued = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    certIssued := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2024Da266113
