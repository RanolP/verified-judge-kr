import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1999-12-10 선고 98두2881 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1999-12-10_98두2881.md` (sha256 `c9373be64699156f…`).
문장 대장: `docs/devcharge5/ledger/98두2881.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C98Du2881

namespace I1

/-!
## 쟁점 98두2881-1 — 보정용

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖추지 못했다(또는 부과 대상에서 빠진다)
[s9] 원문: "연접한 토지가 아니라고 판단하였는바, 기록에 비추어 보면 원심의 그와 같은 판단은 수긍이 가고"

**미증명** (rule_gap): 순환: 다툰 쟁점이 두 토지가 사회통념상 하나의 토지로 연접했는지다. 규칙에서 이는 평가 술어(oneLandSocially)이고, 약 200m 거리와 사이의 공장·밭에서 이를 부정하는 규칙이 없다. 법원의 평가를 전제로 받으면 결론을 되풀이하게 된다. 대중음식점부지의 허가 면적·허가일·지역도 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "대중음식점부지 조성을 위하여 산림훼손허가를 받아 공사를 시행한 토지" -/
  f1 : w.kind = some .landForming
  /-- [s9] 원문: "대중음식점부지 조성을 위하여 산림훼손허가를 받아 공사를 시행한 토지" -/
  f2 : w.landPermit = some true
  /-- [s9] 원문: "대중음식점부지 조성을 위하여 산림훼손허가를 받아 공사를 시행한 토지" -/
  f3 : w.landWork = some true
  /-- [s9] 원문: "그 사이의 거리도 약 200m나 떨어져 있어" -/
  f4 : w.touching = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .landForming
    landPermit := some true
    landWork := some true
    touching := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C98Du2881
