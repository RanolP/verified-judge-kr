import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2001-04-13 선고 99두11738 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-04-13_99두11738.md` (sha256 `a8cc12ff9b7b2011…`).
문장 대장: `docs/cit28/ledger/99두11738.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C99Du11738

namespace I1

/-!
## 쟁점 99두11738-1 — 보정용

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s10] 원문: "비업무용 부동산에 해당하지 아니하는 것으로 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: insurer_holding
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 재산을 운용하는 방법의 하나로 총자산의 15%를 초과하지 않는 범위 내에서 보유한" -/
  f1 : w.insurerHolding = true
  /-- [s10] 원문: "법시행규칙 제18조 제3항 제1호에 의한" -/
  f2 : w.ground = .unused
  /-- [m1] 원문: "구 법인세법(1990. 12. 31. 법률 제4282호로 개정되어 1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제18조의3 제1항 제1호" -/
  f3 : w.lawBefore = some 5581

theorem holding (w : World) (hf : Findings w) : ¬ RealtyTarget w := by
  intro h
  exact h.2.2.2.2.2.2.2.2.1 ⟨hf.f2, hf.f1, Or.inr ⟨5581, hf.f3, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insurerHolding := true
    ground := .unused
    lawBefore := some 5581 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99두11738-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "이러한 점을 제대로 심리하지 아니한 채"

**미증명** (court_undetermined): 대법원은 제2·3토지가 제3항 제2호·제4호에 해당할 "여지"가 있다고만 하고 심리하라며 환송했다.
-/

end I2

end VJK.CIT.Interest.Cases.C99Du11738
