import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1988-09-27 선고 87누465 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-09-27_87누465.md` (sha256 `c394d4ce07fb48e6…`).
문장 대장: `docs/cit40/ledger/87누465.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C87Nu465

namespace I1

/-!
## 쟁점 87누465-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다
[s16] 원문: "손금의 귀속시기를 잘못 판정하여"

이 판결이 스스로 세운 법리로 증명함: writeOffLoss
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "채권이 법적으로 소멸된 것이 아님은 명백" -/
  f1 : w.item = Item.lossClaim
  /-- [s15] 원문: "1983.7.1.부터 1984.6.30.까지의 이 사건 사업년도" -/
  f2 : w.yStart = some 19830701
  /-- [s15] 원문: "1983.7.1.부터 1984.6.30.까지의 이 사건 사업년도" -/
  f3 : w.yEnd = some 19840630
  /-- [s15] 원문: "이 사건 사업년도의 손금으로 귀속될 것은 아니라고" -/
  f4 : w.disp = false
  /-- [s15] 원문: "원고법인이 이 사건 사업년도의 대손금으로 손금경리하고 있는" -/
  f5 : ∃ d, w.writtenOff = some d ∧ 19830701 ≤ d ∧ d ≤ 19840630

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "사실상 회수불능이 명백하게 된 것" -/
  a1 : w.uncollectible

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Struck w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f5
  exact Or.inr ⟨hf.f4, d, Ref.lossClaim d hf.f1 hd ha.a1, _, _, hf.f2, hf.f3, h1, h2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.lossClaim
    yStart := some 19830701
    yEnd := some 19840630
    disp := false
    writtenOff := some 19840630 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C87Nu465
