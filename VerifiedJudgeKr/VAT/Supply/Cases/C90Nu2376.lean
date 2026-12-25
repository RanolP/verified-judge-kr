import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1990-05-22 선고 90누2376 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-05-22_90누2376.md` (sha256 `af52baa0af694243…`).
문장 대장: `docs/vat6/ledger/90누2376.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C90Nu2376

namespace I1

/-!
## 쟁점 90누2376-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s8] 원문: "부가가치세의 과세대상이 되지 아니할 뿐더러"

**미증명** (rule_gap): 다툼은 준비 중이던 사업의 양도인지다. 건물부지·주차시설이 빠졌고 비품은 임차인이 따로 넘겼는데도 법원은 사업 지장이 없다고 보아 인정했다. 이 누락 항목은 규칙의 생략 가능 항목이 아니고 '지장이 없다'는 평가를 일반화할 조문·법리가 없다. 다만 '동일성을 유지한 포괄 양도'라는 판단을 `identityKept`로 받는 길은 있으나(97누3224 대장은 순환 표시로 받는다) 그것만으로는 Excluded가 서지 않는다. 거래일도 인정사실에 없고 단서 요건이 날짜에 걸려 있다. 평가를 받을지, 선고일을 거래일 상한으로 쓸지는 사람이 정할 일이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "위 증축중인 건물" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "일괄하여 양도" -/
  f2 : w.cause = some .transfer
  /-- [s8] 원문: "같은 상호로 관광숙박업을 경영" -/
  f3 : w.transfereeSameBusiness = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    cause := some .transfer
    transfereeSameBusiness := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C90Nu2376
