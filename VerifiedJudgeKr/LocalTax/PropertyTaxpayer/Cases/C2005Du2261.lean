import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2006-11-09 선고 2005두2261 (재산세부과처분취소·취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-11-09_2005두2261.md` (sha256 `b1da6eee20f61213…`).
문장 대장: `docs/prop107/ledger/2005두2261.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2005Du2261

namespace I2

/-!
## 쟁점 2005두2261-2 — 보정용

법원의 결론: 지목된 사람은 납세의무자가 아니다(파기환송은 그 방향)
[s25] 원문: "원고가 이 사건 각 과세기준일 현재 위 지분에 대한 사실상의 소유자라고 할 수는 없다"

**미증명** (no_facts): 원고가 지분을 승계취득하지 않았다는 적극적 사실(대금 미지급, 승계 약정 부존재 등)이 없다. 판결은 "인정할 만한 자료가 발견되지 아니하므로"라고 했고 이를 반대 사실로 바꾸지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m6] 원문: "제182조" -/
  f1 : w.taxDate < 20050101
  /-- [s22] 원문: "1/2지분의 소유자로 등재되어 있지 않았음" -/
  f2 : w.inLedger = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ LedgerTaxable w := by
  intro h
  have g := h.2.1
  rw [hf.f2] at g; simp at g

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    inLedger := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.PropertyTaxpayer.Cases.C2005Du2261
