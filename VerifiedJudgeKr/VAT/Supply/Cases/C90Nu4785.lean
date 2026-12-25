import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1991-02-22 선고 90누4785 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-02-22_90누4785.md` (sha256 `92b81ff4a6d27a11…`).
문장 대장: `docs/vat6/ledger/90누4785.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C90Nu4785

namespace I1

/-!
## 쟁점 90누4785-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s8] 원문: "위 건물의 양도에 대한 부가가치세법상의 과세근거가 없다"

**미증명** (rule_conflict): 다툼은 임대업을 끝내며 한 건물 양도를 주된 사업의 우발적·일시적 공급(법 제1조④)이나 부동산매매업 공급으로 과세할 수 있는지다. Supplied는 영위하던 사업의 재화 매도를 공급으로 보므로 이 결론과 맞서는데, 제1조④의 범위를 정하는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "지상에 건물을 신축하고" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "부동산임대업을 영위하여 오다가" -/
  f2 : w.business = some .rental
  /-- [s8] 원문: "위 대지 및 건물을 대금 20억원에 매도하고" -/
  f3 : w.cause = some .sale

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .rental
    cause := some .sale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90누4785-2 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s8] 원문: "잔존하는 재화의 자기에 대한 공급으로 의제할 수도 없고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "지상에 건물을 신축하고" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "부동산임대업을 영위하여 오다가" -/
  f2 : w.business = some .rental
  /-- [s8] 원문: "1987.9.18. 위 부동산임대업을 사실상 폐지한 후" -/
  f3 : w.closedOn = some 19870918
  /-- [s8] 원문: "1987.9.2. 소외 2와 사이에" -/
  f4 : w.contractedOn = some 19870902

theorem holding (w : World) (hf : Findings w) : ¬ ClosureSupply w := by
  intro h
  exact h.2.2.2.2.2 ⟨_, _, hf.f4, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .rental
    closedOn := some 19870918
    contractedOn := some 19870902 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C90Nu4785
