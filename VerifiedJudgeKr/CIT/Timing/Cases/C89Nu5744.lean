import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1990-08-28 선고 89누5744 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-08-28_89누5744.md` (sha256 `72b6991abb369dc9…`).
문장 대장: `docs/cit40/ledger/89누5744.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C89Nu5744

namespace I1

/-!
## 쟁점 89누5744-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다
[s12] 원문: "위 사업년도의 손금에서 제외한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: matchedCommission
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 판매원이 고객과 할부매매계약을 체결하고 그 대금을 수령하여 금 20,000원을 입금하면 판매단가에 따라 금 25,000원 내지 금 32,000원의 판매수수료를 지급" -/
  f1 : w.saleCost = some .commission
  /-- [s12] 원문: "당해 사업년도 회수기일미도래할부매출액에 대응하는 부분" -/
  f2 : w.installmentNotDue = true
  /-- [s12] 원문: "원고 회사의 1983년도 판매수수료" -/
  f3 : w.yName = some 1983

theorem holding (w : World) (hf : Findings w) : Outside w := by
  exact Or.inr (.installmentNotDue ⟨_, hf.f1⟩ hf.f2 ⟨1983, hf.f3, by decide, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    saleCost := some .commission
    installmentNotDue := true
    yName := some 1983 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C89Nu5744
