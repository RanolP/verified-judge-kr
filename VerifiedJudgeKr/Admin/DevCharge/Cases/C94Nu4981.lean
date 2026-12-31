import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1995-03-14 선고 94누4981 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-03-14_94누4981.md` (sha256 `dc93fe8ff174cc2f…`).
문장 대장: `docs/devcharge5/ledger/94누4981.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C94Nu4981

namespace I1

/-!
## 쟁점 94누4981-1 — 검증용(사후 검증)

법원의 결론: 개발비용으로 공제한다
[s10] 원문: "타인 소유의 위 7필지에 지출한 진입로 개설비용도 개발비용으로 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: road_on_others_land
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고가 자기의 비용으로 이 사건 개발사업구역 내에 있는 타인 소유의 7필지에 진입로를 개설하고" -/
  f1 : w.spent = some true
  /-- [s10] 원문: "원고가 자기의 비용으로 이 사건 개발사업구역 내에 있는 타인 소유의 7필지에 진입로를 개설하고" -/
  f2 : w.roadOnOthers = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이로 인하여 원고 소유의 2필지의 토지의 편익을 증진시키게 되었음을 알 수 있으므로" -/
  a1 : w.benefitsOwnLand

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OthersLandRoadCost w := by
  exact ⟨hf.f1, hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    spent := some true
    roadOnOthers := some true
    benefitsOwnLand := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C94Nu4981
