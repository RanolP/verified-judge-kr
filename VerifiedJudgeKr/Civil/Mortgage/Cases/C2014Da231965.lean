import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2016-03-10 선고 2014다231965 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2016-03-10_2014다231965.md` (sha256 `ff96c187e2cd00ac…`).
문장 대장: `docs/mort360/ledger/2014다231965.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2014Da231965

namespace I1

/-!
## 쟁점 2014다231965-1 — 검증용(사후 검증)

법원의 결론: 채무자 소유 부동산의 대가에서 먼저 배당한다
[s15] 원문: "만족되지 못한 부분에 한하여 물상보증인인 소외 1 지분의 경매대가에서 추가로 배당하여야 한다고 판단한 것은 위 법리에 따른 것으로서 정당하다"

**미증명** (no_facts): 두 지분의 경매대가를 동시에 배당했다는 사실과 공동저당권이라는 사실을 직접 말하는 구절이 없다(동시배당은 s14의 법리 문장에만 나온다). s15의 배당 순서는 다툰 결론 그 자체라 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "채무자인 소외 2 지분" -/
  f1 : w.ownerA = some .debtor
  /-- [s15] 원문: "물상보증인인 소외 1 지분" -/
  f2 : w.ownerB = some .surety
  /-- [s15] 원문: "피고 명의 근저당권" -/
  f3 : w.kind = some .keun

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ ProRata w := by
  exact not_proRata_of_mixed (Or.inl ⟨hf.f1, hf.f2⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ownerA := some .debtor
    ownerB := some .surety
    kind := some .keun }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2014Da231965
