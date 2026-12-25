import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2017-09-21 선고 2015두60884 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-09-21_2015두60884.md` (sha256 `7f06f1d7b17d5500…`).
문장 대장: `docs/cit19/ledger/2015두60884.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2015Du60884

namespace I1

/-!
## 쟁점 2015두60884-1 — 검증용(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s18] 원문: "원고가 소외 1에게 2006 사업연도부터 2009 사업연도까지 지급한 이 사건 보수는 특별한 사정이 없는 한 대표이사의 직무집행에 대한 정상적인 대가라기보다는 법인에 유보된 이익을 분여하기 위하여 보수의 형식을 취한 것으로서 실질적인 이익처분에 해당하여 손금불산입의 대상이 된다고 보아야 한다"

**미증명** (rule_gap): 보수가 직무집행의 대가가 아니라 이익분여인지는 영업이익 대비 비중, 격차, 무배당, 의도 등 제반 사정의 종합 판단이다. 그 사정들을 결론으로 잇는 원자 사실 규칙이 없고, '실질적인 이익처분'을 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "소외 1은 원고의 1인 주주이면서 대표이사로서" -/
  f1 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2015Du60884
