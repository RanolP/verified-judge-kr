import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1985-08-20 선고 85누263 (지방세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-08-20_85누263.md` (sha256 `1ecc0bd6d7b49a9c…`).
문장 대장: `docs/lux13/ledger/85누263.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C85Nu263

namespace I1

/-!
## 쟁점 85누263-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s9] 원문: "위 인정사실을 전제로 판단 역시 위 설시한 법리에 따른 것으로서 정당하고 거기에 아무런 위법도 없다"

**미증명** (no_facts): (1) 판결문에 재산세 납기개시일(과세기준일)의 날짜도 '개정되기 전의 것' 표기도 없어 시행령·시행규칙의 버전(OldRule)을 고를 수 없다. 휴업 기간(1982. 12.~1983. 7.)만 적혀 있고 선고일은 쓰지 않는다. (2) 납기개시일에 영업 중이었는지를 말하는 구절이 없고, 이 건물의 현황이 영업장으로서의 실체를 갖추었다는 판단을 이 사건에 대해 직접 말한 구절도 없다(s8은 일반 법리이고 s9는 그 법리에 따른 원심 판단이 정당하다고만 했다). (3) 과세관청의 처분 근거를 말하는 문장이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 재산세 납기개시일 현재" -/
  f1 : w.tax = .property
  /-- [s9] 원문: "위 휴업기간을 제외한 기간에는 캬바레 영업장소로 사용되어 온 사실" -/
  f2 : w.venue = .danceBar
  /-- [s9] 원문: "지상건물 연면적 3,546.81 평방미터 중 지하 1층 건평 851.11평방미터" -/
  f3 : w.object = .building
  /-- [s9] 원문: "지하 1층 건평 851.11평방미터는 무도유흥 전문음식점 영업장소인" -/
  f4 : w.venueArea = some (.m2 8511100)
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.ruleBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.lawBefore = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .property
    venue := .danceBar
    venueArea := some (.m2 8511100) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C85Nu263
