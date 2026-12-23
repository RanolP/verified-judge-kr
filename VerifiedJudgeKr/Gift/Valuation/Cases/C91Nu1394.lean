import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1991-06-11 선고 91누1394 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-06-11_91누1394.md` (sha256 `0a9aa5cb4a922cfc…`).
문장 대장: `docs/inh60/ledger/91누1394.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C91Nu1394

namespace I1

/-!
## 쟁점 91누1394-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s9] 원문: "그 증여재산의 가액산정이 잘못되어 위법하다고 판단하였는바, 이는 위와 같은 취지의 것으로 옳고"

**미증명** (vocab_gap): 법원이 인정한 사실은 과세관청이 비상장주식 8,500주의 가액을 '그 액면가액 기준으로 산출'했다는 것이다(s9). World의 평가방법은 market(매매등의 가액을 시가로 봄)과 supplementary(법령의 보충적 평가방법으로 평가함) 둘뿐이어서, 시가도 아니고 구 시행령 제5조 제5항의 유가증권 평가방법도 아닌 액면가액 평가를 옮길 수 없다. w.method = .supplementary로 두고 ¬ w.suppApplied를 판단 전제로 받으면 과세관청이 보충적 평가방법을 썼다는, 판결문에 없는 사실을 전제하게 된다. 시가(매매실례)가 있는지에 관한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1988.12.26. 법률 제4022호로 개정되기 전의 것) 제34조의5, 제9조 제1, 2항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "이 사건 증여세 등의 부과처분" -/
  f2 : w.cause = .gift
  /-- [s9] 원문: "비상장주식 8,500주" -/
  f3 : w.asset = .unlistedShare

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    asset := .unlistedShare }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C91Nu1394
