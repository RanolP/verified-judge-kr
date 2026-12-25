import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2015-05-28 선고 2014두43257 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-05-28_2014두43257.md` (sha256 `9001720e9fbf4f67…`).
문장 대장: `docs/nts81/ledger/2014두43257.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2014Du43257

namespace I2

/-!
## 쟁점 2014두43257-2 — 검증용(사후 검증)

법원의 결론: 과세자료 처리를 위한 재조사 예외에 해당하지 않는다
[s14] 원문: "‘각종 과세자료의 처리를 위한 재조사’에 해당한다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: tax_data
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "피고가 종전 세무조사에서 작성 또는 취득한 과세자료는 구 국세기본법 시행령 제63조의2 제2호 전단에 정한 ‘각종 과세자료의 처리를 위한 재조사’에서의 ‘과세자료’에 해당하지 아니하므로, 이와 같은 과세자료에 기초하여 광주지방국세청이 감사 과정에서 실시한 재조사" -/
  f1 : w.materialFromPriorAudit = true

theorem holding (w : World) (hf : Findings w) : ¬ ReauditEstablished w .taxData := by
  intro h
  have h1 := h.2
  rw [hf.f1] at h1
  exact absurd h1 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    materialFromPriorAudit := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS81.Cases.C2014Du43257
