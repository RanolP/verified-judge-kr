import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1990-07-10 선고 89누6839 (도로부당이득금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1990-07-10_89누6839.md` (sha256 `a027125ab83e728f…`).
문장 대장: `docs/admappeal27/ledger/89누6839.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C89Nu6839

namespace I1

/-!
## 쟁점 89누6839-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s31] 원문: "원심으로서는 이점을 살펴 보았어야 할 것이다"

**미증명** (court_undetermined): 대법원은 청구기간을 알리지 않았다면 처분이 있은 날부터 180일 안에 이의를 제출할 수 있다고 하고, 알리지 않았는지를 심리하라며 파기환송했다. 불고지는 가정으로만 말했으므로 전제로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "1987.2.2.에 이르러서야 피고에게 행정심판청구서를 제출한 사실이 인정되므로" -/
  f1 : w.filed = some 19870202
  /-- [s15] 원문: "원고들은 이 사건 부당이득금부과처분을 그 달 16일경 각 고지받고도" -/
  f2 : w.thirdParty = some false
  /-- [s25] 원문: "그 통지를 받은 날로부터 10일이내에 그 지방자치단체 의장에게 이의를 제출하도록 되어 있음은 원심판시와 같으나" -/
  f3 : w.special = some 10

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19870202
    thirdParty := some false
    special := some 10 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C89Nu6839
