import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2005-04-29 선고 2005도70 (저작권법위반·부정경쟁방지및영업비밀보호에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2005-04-29_2005도70.md` (sha256 `b30fddd554bafb1c…`).
문장 대장: `docs/copyright/ledger/2005도70.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2005Do70

namespace I1

/-!
## 쟁점 2005도70-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s9] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 수입한 팽이의 캐릭터가 허락 없이 만들어진 것이라는 인정사실 구절이 없다(무허락). 상고이유의 다툼(캐릭터의 주지성은 고려 사항이 아님)은 [s10]의 법률 판단이다. 빠진 사실: 수입한 팽이의 캐릭터가 저작권자의 허락 없이 만들어졌다는 인정사실.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "국내에 배포할 목적으로 중국으로부터 수입함으로써" -/
  f1 : w.importedToDistribute

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    importedToDistribute := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2005Do70
