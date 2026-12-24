import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1982-12-28 선고 82누229 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-12-28_82누229.md` (sha256 `5acbbe0cfa5a0dde…`).
문장 대장: `docs/cit67/ledger/82누229.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C82Nu229

namespace I1

/-!
## 쟁점 82누229-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s23] 원문: "변경된 대표자의 재직기간의 일수에 따라 안분계산한 금액을 당해 대표자에 귀속된 것으로 판단한 원심의 조치는 정당하고"

**미증명** (rule_gap): 다툼은 원천징수를 거치지 않고 종합소득세를 직접 부과(가산세 포함)할 수 있는지와 근속일수 안분이다. 규칙에 둘 다 없고, Chargeable은 다투지 않은 추계 대표자 상여만 말해 다툼 없이 성립한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "법인세의 과세표준금액을 금 21,527,669원으로 추계조사 결정하였다가" -/
  f1 : w.estimated = some true
  /-- [s8] 원문: "소외 서한중장비주식회사의 대표자로 근무한 사실" -/
  f2 : w.position = some .registeredRep
  /-- [s9] 원문: "대표자에 대하여 상여처분된 것으로 본 것" -/
  f3 : w.disposed = some .bonus

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    estimated := some true
    position := some .registeredRep
    disposed := some .bonus }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C82Nu229
