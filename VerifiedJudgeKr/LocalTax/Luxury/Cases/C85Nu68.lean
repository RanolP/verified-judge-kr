import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1986-09-09 선고 85누68 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-09_85누68.md` (sha256 `75eb4c6d4a4bf303…`).
원심: 대구고등법원 1984-12-28 선고 84구172, precedent-kr `세무/하급심/대구고등법원_1984-12-28_84구172.md` (sha256 `d9a6e010b5b1adae…`).
문장 대장: `docs/lux13/ledger/85누68.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C85Nu68

namespace I1

/-!
## 쟁점 85누68-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s15] 원문: "원고들이 취득세중과세의 대상이 되는 골프연습장용 토지를 취득한 것으로 볼 수 없다고 한 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: bare_land
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고들이 이 사건 토지를 매수할때" -/
  f1 : w.object = .land
  /-- [원심 대구고등법원 1984-12-28 선고 84구172 · a14] 원문: "소정의 고급오락장용토지 즉 골프연습장용 건축물에 부속된 토지에 해당한다하여"
  상급심에서 파기·배척되지 않음: 처분의 근거로 당사자 사이에 다툼 없는 사실(a16) -/
  f2 : w.ground = .entertainment
  /-- [원심 대구고등법원 1984-12-28 선고 84구172 · a16] 원문: "그 추가취득세로서"
  상급심에서 파기·배척되지 않음: 처분의 세목으로 당사자 사이에 다툼 없는 사실(a16) -/
  f3 : w.tax = .acquisition
  /-- [s14] 원문: "골프연습장시설은 매매목적 물에서 제외하여" -/
  f4 : w.buildingExcluded = true
  /-- [s14] 원문: "매도인이 약 한달 후에 이를 철거하여 주기로 약정하였으나" -/
  f5 : w.demolitionAgreed = true
  /-- [s14] 원문: "위 소외인이 위 시설의 철거를 거부하고 위 토지를 불법점유하면서 골프연습장을 계속 경영하고 있다는 것이니" -/
  f6 : w.occupantRefuses = true

theorem holding (w : World) (hf : Findings w) : Excepted w := by
  exact .bareLand hf.f2 hf.f3 hf.f1 hf.f4 hf.f5 hf.f6

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := .land
    ground := .entertainment
    tax := .acquisition
    buildingExcluded := true
    demolitionAgreed := true
    occupantRefuses := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C85Nu68
