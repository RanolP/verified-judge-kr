import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2015-01-15 선고 2013다50435 (임금등)

원문: precedent-kr `민사/대법원/대법원_2015-01-15_2013다50435.md` (sha256 `ba8d04675e70682a…`).
문장 대장: `docs/tort766/ledger/2013다50435.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da50435

namespace I1

/-!
## 쟁점 2013다50435-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s12] 원문: "원심의 이와 같은 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 판결문에 안 날(knewOn)에 관한 날짜 있는 판단도, 권리행사일(claimDate)을 말하는 구절도 없다. 법원의 판단은 '원고나 부동산개발팀장 소외인은 부곡레저의 이익을 정당하게 보전할 권한을 가진 임직원 등에 해당하지 아니한다'(s11, s12 수긍)는 것, 곧 그들이 안 것으로는 단기시효가 진행하지 않는다는 것뿐이다. 누가 안 것인지를 가르는 어휘가 World에 없고(knewOn은 날짜만 받는다), 이 판단은 '어느 날에도 알지 못했다'는 뜻이 아니어서 knewOn 명제로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "부곡레저의 공동대표이사인 피고 1, 3이 공모하여 부곡레저의 자금을 횡령하는 불법행위를 저질렀다는 이유로 부곡레저가 피고 1, 3에 대한 손해배상청구권" -/
  f1 : w.basis = .tort

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2013Da50435
