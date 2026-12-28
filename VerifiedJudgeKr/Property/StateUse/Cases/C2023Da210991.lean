import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2024-10-08 선고 2023다210991 (부당이득금[주택재개발정비사업 정비구역에 포함된 국·공유재산 중 일반재산을 점유·사용한 사업시행자에 대한 변상금 부과처분이 당연무효인지 여부가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2024-10-08_2023다210991.md` (sha256 `5987127e43825893…`).
문장 대장: `docs/stateprop72/ledger/2023다210991.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2023Da210991

namespace I1

/-!
## 쟁점 2023다210991-1 — 보정용

법원의 결론: 변상금 부과 대상이 아니다
[s24] 원문: "쟁점 토지의 점유를 이유로 한 원고에 대한 변상금 부과처분은 점유나 사용·수익을 정당화할 법적 지위에 있는 자에 대하여 이루어진 것으로서 당연무효이다"

**미증명** (vocab_gap): 순환: 정당화할 법적 지위가 있는지가 바로 다툰 점이어서 otherJustified를 판단 전제로 받을 수 없다. Ground의 projectAcquirer는 점용·사용 허가의 의제를 요건으로 적는데, 쟁점 토지는 일반재산이고 이 법원은 일반재산에는 허가 의제 규정이 없다고 했다(s20). 인정사실은 사업시행인가 당시 양도가 예정되었고 사용관계를 달리 정하지 않았다는 것(s23)뿐이어서 이 생성자로 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "국유재산법 제2조 제9호, 제72조 제1항, 공유재산 및 물품 관리법 제2조 제9호, 제81조 제1항" -/
  f1 : w.regime = .state ∨ w.regime = .localGov
  /-- [s24] 원문: "쟁점 토지의 점유를 이유로 한 원고에 대한 변상금 부과처분" -/
  f2 : w.act = some .levySurcharge

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .levySurcharge }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2023Da210991
