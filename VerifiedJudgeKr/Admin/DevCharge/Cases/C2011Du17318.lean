import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2013-07-11 선고 2011두17318 (개발부담금 부과처분 취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-07-11_2011두17318.md` (sha256 `708c7918ad4cd7c1…`).
문장 대장: `docs/devcharge5/ledger/2011두17318.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2011Du17318

namespace I1

/-!
## 쟁점 2011두17318-1 — 보정용

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖췄다(또는 다툰 요건을 갖췄다)
[s17] 원문: "하나의 개발사업이 시행되는 것으로 간주하여 개발부담금을 부과한 피고의 이 사건 처분을 적법하다고 판단한 것은 정당하고"

**미증명** (rule_gap): 순환: 다툰 쟁점이 두 사업구역이 연접한 토지인지다. 물리적으로는 떨어져 있어 사회통념상 하나의 토지라는 평가(oneLandSocially)로만 합산할 수 있는데, 거리·사이 토지의 소유와 이용·상호 편익에서 이를 끌어내는 규칙이 없다. 이 평가를 전제로 받으면 결론을 되풀이하게 된다. 인가일과 지역을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 제2개발사업구역인 같은 리 (지번 2 생략) 대 1,830㎡" -/
  f1 : w.permitArea = some 183000
  /-- [s14] 원문: "이 사건 개발사업구역인 화성시 팔탄면 율암리 (지번 1 생략) 대 1,645㎡" -/
  f2 : w.otherArea = some 164500
  /-- [s14] 원문: "서로 약 50m 정도 떨어져 있으며 최단거리가 약 35m에 해당하는 사실" -/
  f3 : w.touching = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    permitArea := some 183000
    otherArea := some 164500
    touching := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2011Du17318
