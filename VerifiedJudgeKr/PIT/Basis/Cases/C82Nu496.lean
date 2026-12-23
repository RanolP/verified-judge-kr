import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1983-04-12 선고 82누496 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-04-12_82누496.md` (sha256 `06c97a5327a6d4b3…`).
문장 대장: `docs/pit96/ledger/82누496.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C82Nu496

namespace I1

/-!
## 쟁점 82누496-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s16] 원문: "그 신고가 없어서 실지거래가액을 조사하지 아니하고 기준싯가를 기준으로 양도차익을 결정하여 산출한 세액으로 한 과세처분은 적법하다"

**미증명** (no_facts): 판결문에 양도일도 적용 법령의 개정 표기도 없어 어느 시기의 조문인지(OldActualEra 등) 정할 수 없다. 실지거래가액을 확인할 수 없다고 법원이 인정한 구절도 없다(신고가 없어 조사하지 않았다는 구절뿐이다). 과세표준확정신고가 없었다는 것도 피고가 본 내용과 원고 주장으로만 나온다. 기준시가 과세가 적법하려면 필요한 시기·Unclear 요건을 세울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "취득 및 양도가액을 모두 기준싯가에 의하여 양도소득세의 과세표준액을 결정하여 한 이 사건 과세처분" -/
  f1 : w.assessed = .standard
  /-- [s16] 원문: "그 신고가 없어서" -/
  f2 : w.prelim = .none
  /-- [s9] 원문: "이 사건 부동산" -/
  f3 : w.asset = .realty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .standard }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C82Nu496
