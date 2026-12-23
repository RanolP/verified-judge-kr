import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 1987-03-24 선고 86누914 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-03-24_86누914.md` (sha256 `e4300f10947ef9fb…`).
문장 대장: `docs/pit104/ledger/86누914.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C86Nu914

namespace I1

/-!
## 쟁점 86누914-1 — hold-out(사후 검증)

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s14] 원문: "피고가 위 부동산의 양도를 미등기 양도자산으로 취급하여 부과처분하였음은 위법하다고 판단한 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: nominee_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "피고가 위 부동산의 양도를 미등기 양도자산으로 취급하여 부과처분하였음" -/
  f1 : w.applied = .unregistered
  /-- [s9] 원문: "그 소유권이전등기 명의만은 아들인 소외 이종현과 사위인 소외 고강일로 하였다가" -/
  f2 : w.reg = .nominee
  /-- [s9] 원문: "1984.1.9 그중 2분의 1지분을 소외 손기택 외 2명에게 매도하였다는 것" -/
  f3 : w.transferDate = some 19840109
  /-- [s9] 원문: "성남시 분당동 43의7 임야 27,273평방미터" -/
  f4 : w.asset = .realEstate

theorem holding (w : World) (hf : Findings w) : ¬ Applies w := by
  rw [applies_unregistered hf.f1]
  exact not_unregistered_of_registered w (Or.inr hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reg := .nominee
    transferDate := some 19840109
    asset := .realEstate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C86Nu914
