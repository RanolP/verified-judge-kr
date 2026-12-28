import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2017-12-07 선고 2014두2737 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2017-12-07_2014두2737.md` (sha256 `223d68e2626a609b…`).
문장 대장: `docs/devcharge5/ledger/2014두2737.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2014Du2737

namespace I1

/-!
## 쟁점 2014두2737-1 — 검증용(사후 검증)

법원의 결론: 개발부담금 부과 대상이 아니다
[s12] 원문: "임대주택 건설사업은 개발부담금 부과 대상에서 제외되고"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이 사건 조항에 따르면 이 사건 택지개발사업 중 임대주택 건설사업은" -/
  a1 : w.rentalPart = some true

theorem holding (w : World) (ha : Assessments w) : ¬ Covered w := by
  exact fun c => c.2.2.2.2 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rentalPart := some true }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2014Du2737
