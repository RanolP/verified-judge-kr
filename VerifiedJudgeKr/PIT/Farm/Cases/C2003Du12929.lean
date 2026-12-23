import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 2004-11-25 선고 2003두12929 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-11-25_2003두12929.md` (sha256 `b1b51f90c363894d…`).
문장 대장: `docs/farm69/ledger/2003두12929.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C2003Du12929

namespace I1

/-!
## 쟁점 2003두12929-1 — 보정용

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s25] 원문: "같은 취지의 원심판결은 정당하고"

**미증명** (no_facts): 이 쟁점은 종전 통작거리규정(20km)과 면세 경과규정이 1999. 1. 1. 이후 양도분에 적용되는지에 관한 법령 해석이다. 판결문에는 이 사건 토지의 양도일, 원고의 경작 사실(누가 언제부터 언제까지), 거주지와 농지 사이의 거리를 인정한 구절이 없다. s24의 '1999. 1. 1. 이후에 양도된 농지에 관하여는'은 일반 법리 문장이어서 양도일의 근거로 삼지 않았다. 경작 사실이 없으므로 ¬ Years w(따라서 ¬ Requisite w)를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m9] 원문: "구 조세특례제한법(1999. 3. 12. 대통령령 제16184호로 개정되기 전의 것) 제69조 제1항 제1호" -/
  f1 : w.basis = .stta69
  /-- [m13] 원문: "구 조세특례제한법시행령(1999. 3. 12. 대통령령 제16184호로 개정되기 전의 것) 제66조 제4항" -/
  f2 : w.decreeBefore = some 16184

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .stta69
    decreeBefore := some 16184 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003두12929-2 — 보정용

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s29] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 판결문이 적은 사실은 원고가 1980.경부터 토지를 소유했고, 1990. 3. 23.경부터 대전 중구에 거주하기 시작했으며, 대전 중구는 1988. 1. 1. 행정구역개편으로 토지 소재지인 대전 유성구와 연접하지 않게 되었다는 것(s28), 유성구에 실제 거주했다는 주장은 증거가 없다는 것(s32)이다. 양도일과 경작 사실(누가 언제부터 언제까지 경작했는지), 1990. 3. 23. 전의 거주지를 인정한 구절이 없다. World에서 거주지는 경작 사실(Spell)의 home으로만 적을 수 있어 경작 사실 없이 거주 사실만 옮길 수 없고, 인정된 경작 사실 전부가 무엇인지 모르므로 ¬ Years w를 끌어낼 수 없다. 법원이 '8년 거주요건을 갖추지 못했다'고 직접 말한 구절도 없어(중구를 연접구로 볼 수 없다는 판단뿐) 판단 전제로도 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m9] 원문: "구 조세특례제한법(1999. 3. 12. 대통령령 제16184호로 개정되기 전의 것) 제69조 제1항 제1호" -/
  f1 : w.basis = .stta69
  /-- [m13] 원문: "구 조세특례제한법시행령(1999. 3. 12. 대통령령 제16184호로 개정되기 전의 것) 제66조 제4항" -/
  f2 : w.decreeBefore = some 16184

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .stta69
    decreeBefore := some 16184 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Farm.Cases.C2003Du12929
