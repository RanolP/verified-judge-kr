import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 서울중앙지방법원 2021-08-19 선고 2019가합563778 (부당이득금)

원문: precedent-kr `민사/하급심/서울중앙지방법원_2021-08-19_2019가합563778.md` (sha256 `369f2499e296c2c3…`).
문장 대장: `docs/guar428/ledger/2019가합563778.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2019GaHap563778

namespace I1

/-!
## 쟁점 2019가합563778-1 — hold-out(사후 검증)

법원의 결론: 보증인 보호를 위한 특별법이 적용되지 않는다
[s57] 원문: "피고는 보증인 보호법상 보증인에 해당하지 아니하므로"

**미증명** (other): 순환. 기업이 영위하는 사업과 관련된 타인의 채무를 보증한 경우에 해당한다는 법원의 답은 평가 술어 otherExcluded와 같다. 그 판단을 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "2015. 1. 9.부터 2016. 12. 22.까지" -/
  f1 : 20150109 ≤ w.madeOn ∧ w.madeOn ≤ 20161222
  /-- [s24] 원문: "원고는 이 사건 각 대출약정에 관한 여신거래약정서의 연대보증인란에 기명·날인하였고" -/
  f2 : w.personal = true
  /-- [s23] 원문: "각 수산물담보대출(이하 ‘이 사건 각 대출’이라고 한다)약정을 체결하였다" -/
  f3 : w.moneyDebt = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 20150109 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2019GaHap563778
