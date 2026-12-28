import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2012-02-09 선고 2010두18734 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2012-02-09_2010두18734.md` (sha256 `49f47c107e5a9b97…`).
문장 대장: `docs/devcharge5/ledger/2010두18734.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2010Du18734

namespace I1

/-!
## 쟁점 2010두18734-1 — 검증용(사후 검증)

법원의 결론: 실제 매입가액으로 산정하지 않는다
[s32] 원문: "피고가 이 사건 1 내지 5, 8 토지에 관하여는 개별공시지가를 기준으로, 이 사건 6, 7 토지에 관하여는 수용재결금액을 기준으로 개시시점지가를 산정하여야 한다고 판단한 것은 결국 정당하므로"

**미증명** (rule_gap): 순환: 다툰 것은 토지를 토지수용법령에 의한 협의 또는 수용(제4호)으로 취득했는가다. 법원은 취득 때 사업시행자가 아니었거나 토지조서 작성·감정평가를 하지 않았거나 소송 중 임의로 합의·화해했다는 사실에서 제4호 취득이 아니라고 봤는데, 규칙에는 협의취득으로 인정되는 절차 요건도, 2003. 1. 1. 전 사업인정에 종전 토지수용법을 적용한다는 법리도 없다. acquisition을 privateSale로 적으면 다툰 평가를 값 필드에 숨기게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 개발이익환수에 관한 법률(2008. 3. 14. 법률 제9045호로 개정되기 전의 것) 제10조 제3항 제4호" -/
  f1 : w.priceRegime = some .enumerated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priceRegime := some .enumerated }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2010Du18734
