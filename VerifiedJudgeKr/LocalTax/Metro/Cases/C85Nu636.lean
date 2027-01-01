import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1985-11-26 선고 85누636 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-11-26_85누636.md` (sha256 `0cf498d3c9084a22…`).
문장 대장: `docs/metro13/ledger/85누636.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C85Nu636

namespace I1

/-!
## 쟁점 85누636-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s8] 원문: "이 사건 부동산등기는 원고의 지점이전에 따른 것으로서 지점설치에 따른 등기라고는 할 수 없다고 판시하고 있는바, 기록에 의하여 살펴보면 원심의 위 인정, 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: moved_branch
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "지방세법 제138조 제1항 제3호의 요건에 해당되지 않는데도 중과한 이 사건 처분" -/
  f1 : w.basis = .metroCorp
  /-- [s8] 원문: "이 사건 등록세를 중과한 처분" -/
  f2 : w.tax = .registration
  /-- [s8] 원문: "이 사건 부동산등기는 원고의 지점이전에 따른 것으로서 지점설치에 따른 등기라고는 할 수 없다" -/
  f3 : w.eventKind = .branch
  /-- [s8] 원문: "서울 성동구 화양동 21의 6으로 이전하고" -/
  f4 : w.fromPlace = some .seoul
  /-- [s8] 원문: "이 사건 영등포구 영등포동 8가 86의 2의 대지와 지상건물을 매수하여 지점이전절차를 밟고" -/
  f5 : w.eventPlace = some .seoul
  /-- [s8] 원문: "이 사건 영등포구 영등포동 8가 86의 2의 대지와 지상건물" -/
  f6 : w.propPlace = some .seoul
  /-- [s8] 원문: "대지와 지상건물을 매수하여 지점이전절차를 밟고, 그 이전등기를 마친 사실" -/
  f7 : w.branchMoved = some true
  /-- [s8] 원문: "서울지점을 1976.4.6 서울 용산구 한남동 76의 24에 설치하였다가" -/
  f8 : w.branchFirstDate = some 19760406
  /-- [s8] 원문: "1982.12.18 이 사건 영등포구 영등포동 8가 86의 2의 대지와 지상건물을 매수하여" -/
  f9 : ∃ a, w.acqDate = some a ∧ 19821218 ≤ a

theorem holding (w : World) (hf : Findings w) : ¬ Heavy w := by
  apply not_heavy_of_not_trigger w hf.f1
  intro h
  simp only [TriggerMet, hf.f3] at h
  obtain ⟨a, haq, hle⟩ := hf.f9
  exact h.2.2.2 ⟨hf.f7, ⟨.seoul, .seoul, hf.f4, hf.f5, trivial, rfl, fun h => by cases h.1⟩, 19760406, a, hf.f8, haq, Nat.lt_of_lt_of_le (by decide) hle⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .metroCorp
    eventKind := .branch
    fromPlace := some .seoul
    eventPlace := some .seoul
    propPlace := some .seoul
    branchMoved := some true
    branchFirstDate := some 19760406
    acqDate := some 19821218 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C85Nu636
