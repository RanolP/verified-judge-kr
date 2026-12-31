import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2017-12-07 선고 2014두2737 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2017-12-07_2014두2737.md` (sha256 `223d68e2626a609b…`).
원심: 서울고등법원 2014-01-10 선고 2011누30047, precedent-kr `일반행정/하급심/서울고등법원_2014-01-10_2011누30047.md` (sha256 `0f10839b79a06a14…`).
문장 대장: `docs/devcharge5/ledger/2014두2737.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2014Du2737

namespace I1

/-!
## 쟁점 2014두2737-1 — 검증용(사후 검증)

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖추지 못했다(또는 부과 대상에서 빠진다)
[s12] 원문: "이 사건 택지개발사업으로 인한 개발이익 산정에 임대주택용지의 지가를 포함할 수 없다"

이 판결이 스스로 세운 법리로 증명함: rental_separate
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 택지개발사업 중 임대주택 건설사업" -/
  f1 : w.inHousingSite = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 2014-01-10 선고 2011누30047 · a13] 원문: "원고는 원고가 공제를 주장하는 임대주택용지가 위와 같은 개발부담금 부과제외토지라는 취지의 피고의 주장에 대하여 아무런 이의를 제기하지 아니하였다"
  상급심이 수긍함: [s13] "원심의 위와 같은 판단은 정당하다" -/
  a1 : w.rentalPart = some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RentalLandOut w := by
  exact ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    inHousingSite := some true
    rentalPart := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2014Du2737
