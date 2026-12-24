import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1987-12-08 선고 86누4 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-12-08_86누4.md` (sha256 `1dda80105a56f423…`).
문장 대장: `docs/vat6/ledger/86누4.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C86Nu4

namespace I1

/-!
## 쟁점 86누4-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s12] 원문: "소정의 재화의 공급에 해당하고"

**미증명** (rule_gap): 다툼의 핵심은 사택 사용 비용 부담이 사업과 직접 관련 없는 개인목적 사용인지다(unrelatedToBusiness). 사택 유지가 조업에 필수라는 가정 아래의 법원 평가를 빼면 이 요건을 사실에서 끌어낼 조문·법리가 없고, 그 평가 하나를 전제로 받으면 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "전기료, 엘피지가스구입비, 난방용유류대" -/
  f1 : w.object = some .movable
  /-- [s10] 원문: "입주자들이 사택을 사용함에" -/
  f2 : w.use = some .employeePersonal
  /-- [s10] 원문: "그 사용으로 인한 비용을 원고회사가 부담하여 지출" -/
  f3 : w.paid = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable
    use := some .employeePersonal
    paid := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C86Nu4
