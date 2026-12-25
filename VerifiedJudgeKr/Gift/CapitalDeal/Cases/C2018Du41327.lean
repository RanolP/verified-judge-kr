import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2023-06-29 선고 2018두41327 (증여세부과처분취소청구의소)

원문: precedent-kr `세무/대법원/대법원_2023-06-29_2018두41327.md` (sha256 `3e4aea1c8e5c61ef…`).
문장 대장: `docs/gift38/ledger/2018두41327.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2018Du41327

namespace I1

/-!
## 쟁점 2018두41327-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s32] 원문: "원심판결을 파기하고 사건을 다시 심리·판단하도록 원심법원에 환송"

**미증명** (court_undetermined): 간접적 이익도 과세대상이 될 수 있다는 법리만 밝히고, 개발사업 해당 여부·사유 발생일·이익 범위를 다시 심리하라고 환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "제42조 제4항(이하 ‘이 사건 조항’이라 한다)을 적용" -/
  f1 : w.basis = some .valueIncrease

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .valueIncrease }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2018Du41327
