import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2006-10-26 선고 2005두1558 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-10-26_2005두1558.md` (sha256 `7dbd8f48ec25f9e6…`).
문장 대장: `docs/cit28/ledger/2005두1558.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2005Du1558

namespace I1

/-!
## 쟁점 2005두1558-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "정당한 사유 유무에 관한 심리미진의 위법이 있다"

**미증명** (court_undetermined): 대법원은 정당한 사유가 없는 것으로 "볼 여지가 있다"고 하고 심리미진으로 파기환송했다. 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고 회사는 위 매매대금을 회수하여야 할 날에 이를 회수하지 아니한 채 그 회수를 지연시킨 것" -/
  f1 : w.pay = .uncollected

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .uncollected }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2005Du1558
