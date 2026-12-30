import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2015-08-27 선고 2013다203833 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2015-08-27_2013다203833.md` (sha256 `cec4ea4c6dc894f5…`).
문장 대장: `docs/seiz246/ledger/2013다203833.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2013Da203833

namespace I1

/-!
## 쟁점 2013다203833-1 — 보정용

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s15] 원문: "위 집행공탁에 따른 이 사건 배당절차에서 체납처분에 의한 압류채권자인 피고는 배당을 받을 채권자의 지위에 있다"

**미증명** (rule_gap): 영역 밖: 추심명령과 체납처분 압류가 경합한 뒤 집행공탁이 된 배당절차에서 체납처분 압류채권자가 배당을 받을 지위에 있는지(배당이의)가 쟁점이다. 전부명령이 없고, 체납처분 압류가 제229조 제5항의 다른 채권자의 압류에 든다는 것은 일반 법리(s11)로만 말했을 뿐 전부명령의 효력에 적용하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "신탁재산교부청구권 전부를 대상으로 체납처분에 의한 이 사건 압류를 한" -/
  f1 : w.rivals = [{ kind := .tax, whole := some true }]
  /-- [s15] 원문: "원고의 민사집행법에 따른 압류 및 추심명령" -/
  f2 : w.order = some .collect

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .collect
    rivals := [{ kind := .tax, whole := some true }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2013Da203833
