import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2018-04-12 선고 2017두65524 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-04-12_2017두65524.md` (sha256 `bda709e303bcec67…`).
문장 대장: `docs/vat6/ledger/2017두65524.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2017Du65524

namespace I1

/-!
## 쟁점 2017두65524-1 — 검증용(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s22] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 다툼은 감축실적이 재산적 가치 있는 재화인지다. 법원은 거래·정부 구매 가능성에서 가치를 인정했으나 propertyValue를 원자 사실에서 끌어내는 규칙이 없고, 그 판단을 전제로 받으면 곧 결론이다. 원고의 과세사업을 말하는 인정 문장도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고가 인증받아 판매한 감축실적" -/
  f1 : w.object = some .intangible
  /-- [s14] 원문: "감축실적을 판매하는 형식으로 위 공단으로부터" -/
  f2 : w.cause = some .sale
  /-- [s14] 원문: "감축실적을 판매하는 형식" -/
  f3 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Transferred w := by
  exact ⟨hf.f3, _, hf.f2, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .intangible
    cause := some .sale
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2017Du65524
