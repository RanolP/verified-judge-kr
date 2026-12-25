import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2013-04-26 선고 2010다79923 (저작인격권 침해 정지)

원문: precedent-kr `민사/대법원/대법원_2013-04-26_2010다79923.md` (sha256 `2a776a73bfb6e0bd…`).
문장 대장: `docs/copyright/ledger/2010다79923.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2010Da79923

namespace I1

/-!
## 쟁점 2010다79923-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s30] 원문: "동일성유지권 침해에 해당한다고 볼 수 없다"

**미증명** (rule_gap): 다툼은 저작자들이 수정지시 범위의 변경에 동의했는지다. 출판계약 제6항·동의서 등 제반 사정을 종합한 "동의한 것으로 봄이 상당"이 곧 결론이고([s13]의 법리도 종합 판단), 계약 문언에서 동의를 끌어내는 일반 법리가 없다. [s17]의 법리는 동의가 있다는 전제에서만 쓸 수 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "피고 금성출판사가 이 사건 수정지시에 따라 이 사건 교과서를 수정하여" -/
  f1 : w.modifiedUnderOfficialOrder

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    modifiedUnderOfficialOrder := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2010Da79923
