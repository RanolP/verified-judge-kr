import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2015-06-24 선고 2012두7073 (종합부동산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-06-24_2012두7073.md` (sha256 `99559d0e98a18f4c…`).
문장 대장: `docs/ltx106/ledger/2012두7073.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2012Du7073

namespace I1

/-!
## 쟁점 2012두7073-1 — 검증용(사후 검증)

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s16] 원문: "이러한 원심의 판단은 정당하고"

**미증명** (no_facts): 사업계획승인 대상이 아니라는 것은 원심이 결론 낸 적용 결과뿐이고(s15), 제외 요건의 사실(상업·준주거지역, 300세대 미만, 주택 외 시설과 동일건축물, 1세대 297㎡ 이하, 주택 연면적 비율 90% 미만)과 승인·사업시행인가 유무가 판결에 하나도 없다. 적용 결과를 전제로 받으면 결론과 같아진다.
-/

end I1

namespace I3

/-!
## 쟁점 2012두7073-3 — 검증용(사후 검증)

법원의 결론: 과세관청이 적용한 구분이 위법하다(파기환송은 그 방향)
[s45] 원문: "일부만을 별도합산과세대상으로 구분하여 2009년도 종합부동산세와 농어촌특별세를 부과한 부분이 위법하다고 본 원심의 판단은 이와 같은 법리에 따른 것으로서 정당"

이 판결이 스스로 세운 법리로 증명함: basement_floor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s45] 원문: "이 사건 토지의 면적이 이 사건 건물의 지하 1층 바닥면적에 용도지역별 적용배율을 곱하여 계산한 면적을 초과하지 아니하여" -/
  f1 : (-1 : Int) ∈ w.floorsCovering

theorem holding (w : World) (hf : Findings w) : AggBuilding w → WholeLotAgg w := by
  exact fun h => ⟨h, -1, hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    floorsCovering := [-1] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.PropertyClass.Cases.C2012Du7073
