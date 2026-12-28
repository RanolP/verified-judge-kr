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

이 판결이 스스로 세운 법리로 증명함: planned_transferee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "국유재산법 제2조 제9호, 제72조 제1항, 공유재산 및 물품 관리법 제2조 제9호, 제81조 제1항" -/
  f1 : w.regime = .state ∨ w.regime = .localGov
  /-- [s24] 원문: "쟁점 토지의 점유를 이유로 한 원고에 대한 변상금 부과처분" -/
  f2 : w.act = some .levySurcharge
  /-- [s23] 원문: "이 사건 사업시행인가 당시 사업시행계획에 일반재산인 이 사건 제2토지 전부와 이 사건 제3토지 중 일부(이하 ‘쟁점 토지’라 한다)가 모두 사업시행자인 원고에게 양도될 것으로 예정되어 있었고, 그 후 실제로 원고에게 모두 양도된 사실, 사업시행인가 당시 쟁점 토지의 사용관계에 관하여 달리 정한 바도 없는 사실" -/
  f3 : w.ground = some .plannedTransferee

theorem holding (w : World) (hf : Findings w) : Excluded w := by
  exact excluded_of_ground w hf.f3 (by decide) hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .plannedTransferee
    act := some .levySurcharge }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2023Da210991
