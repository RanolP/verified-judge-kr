import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 1987-02-10 선고 86누232 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-02-10_86누232.md` (sha256 `9e91381ab48974fa…`).
문장 대장: `docs/pit104/ledger/86누232.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C86Nu232

namespace I1

/-!
## 쟁점 86누232-1 — hold-out(사후 검증)

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s8] 원문: "이를 소득세법 제70조 제7항에 규정된 미등기양도자산에 해당한다고 판시하여 원고들의 주장을 배척한 것은 위에 말한 미등기양도자산에 관한 법리를 오해하였거나 이유불비의 위법이 있어"

**미증명** (no_facts): 처분이 미등기양도자산의 중과세율을 적용했다는 것(w.applied = .unregistered)을 말하는 구절이 없다. 판결문은 원심이 미등기양도자산에 해당한다고 판시해 원고들의 주장(감면)을 배척했다고만 적고 처분이 적용한 세율 구분을 적지 않았다. 명의수탁자 앞 등기는 원심 확정사실로 있어 미등기양도자산이 아니라는 부분(¬ Unregistered w)만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고들이 그 상속등기를 하지 아니하고 그 해 5.28 소외 2 앞으로 매매를 원인으로 한 소유권이전등기를 해두었다가 1984.7.20 주택건설업자인 소외 3에게 이를 양도한 사실을 확정함으로써 이 사건 부동산에 관한 위 소외 2 앞으로의 등기가 명의신탁에 의한 것이라고 인정하고서도" -/
  f1 : w.reg = .nominee
  /-- [s8] 원문: "1984.7.20 주택건설업자인 소외 3에게 이를 양도한 사실" -/
  f2 : w.transferDate = some 19840720
  /-- [s8] 원문: "이 사건 부동산이 망 소외 1의 소유였는데" -/
  f3 : w.asset = .realEstate

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Unregistered w := by
  exact not_unregistered_of_registered w (Or.inr hf.f1)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reg := .nominee
    transferDate := some 19840720
    asset := .realEstate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C86Nu232
