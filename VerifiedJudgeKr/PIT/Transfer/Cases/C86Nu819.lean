import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1987-03-24 선고 86누819 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-03-24_86누819.md` (sha256 `82cf23f6c8810d1a…`).
문장 대장: `docs/pit88/ledger/86누819.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C86Nu819

namespace I1

/-!
## 쟁점 86누819-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s12] 원문: "채무담보를 위한 양도라고 인정함에 장애가 안된다고 판단한 조치는 정당"

이 판결이 스스로 세운 법리로 증명함: security, security_doc
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "소유권이전청구권 보전의 가등기에 기한 본등기가 채무담보의 목적으로 경료된 것임" -/
  f1 : w.form = some .securityTitle

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.2; simp [Onerous, hf.f1] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .securityTitle }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C86Nu819
