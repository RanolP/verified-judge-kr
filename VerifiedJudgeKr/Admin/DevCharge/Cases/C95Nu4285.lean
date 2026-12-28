import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1995-11-21 선고 95누4285 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-11-21_95누4285.md` (sha256 `a4dda9c6a57494d3…`).
문장 대장: `docs/devcharge5/ledger/95누4285.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C95Nu4285

namespace I1

/-!
## 쟁점 95누4285-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 원심)이 삼은 부과 종료 시점이 잘못됐다
[s8] 원문: "개발사업 완료시점을 오인하고 이에 기하여 토지가액을 평가한 것으로 위법하다"

**미증명** (no_facts): 순환: 착공 때 대지조성이 끝나 있었다(developedThen)는 말은 "완료시점을 착공시점으로 보아야 한다"는 다툰 결론에서만 끌어낼 수 있고, 조성을 마친 시기에 관한 별도의 인정사실이 없다. 적용한 법률의 버전도 판결문이 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그 개발사업 완료시점은 위 건축물에 대한 가사용승인을 받은 1992. 9. 28.로 하여" -/
  f1 : w.assumedEnd = some .tempUse
  /-- [s8] 원문: "피고는 위 건축공사의 착공시점보다 늦은 위 아파트의 가사용승인시점을" -/
  f2 : w.startEarlier = some true
  /-- [s8] 원문: "원고가 위 사업계획의 승인을 받은 1990. 8. 27." -/
  f3 : w.permitDate = some 19900827
  /-- [s8] 원문: "원고가 위 사업계획의 승인을 받은" -/
  f4 : w.planApproved = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assumedEnd := some .tempUse
    startEarlier := some true
    permitDate := some 19900827
    planApproved := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C95Nu4285
