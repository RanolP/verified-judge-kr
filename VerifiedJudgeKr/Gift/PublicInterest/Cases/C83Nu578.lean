import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 1984-09-11 선고 83누578 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-09-11_83누578.md` (sha256 `7716e93dab273e79…`).
문장 대장: `docs/gift48/ledger/83누578.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C83Nu578

namespace I1

/-!
## 쟁점 83누578-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등)
[s13] 원문: "출연한 것이 아니라고 판단한 것은 잘못"

**미증명** (court_undetermined): 평가액을 영으로 적었다는 이유만으로 출연을 부정할 수 없다고 하면서, 허위표시인지 등을 다시 판단하도록 환송했다.
-/

end I1

namespace I2

/-!
## 쟁점 83누578-2 — hold-out(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s20] 원문: "위 망인의 재산상속인들인 원고들에게 상속되었다고 볼 여지가 없다"

이 판결이 스스로 세운 법리로 증명함: will_property
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "여기에 출연한다는 취지의 유언" -/
  f1 : w.byWill = true
  /-- [s19] 원문: "재단법인 담오장학회를 설립" -/
  f2 : w.foundationEstablished = true
  /-- [s19] 원문: "가지고 있던 대여금 1,931,346,095원의 채권" -/
  f3 : w.willAsset = some .claim

theorem holding (w : World) (hf : Findings w) : NotInEstate w := by
  exact ⟨hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    byWill := true
    foundationEstablished := true
    willAsset := some .claim }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.PublicInterest.Cases.C83Nu578
