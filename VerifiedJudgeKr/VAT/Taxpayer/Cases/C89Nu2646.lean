import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1990-02-27 선고 89누2646 (부가가치세부등과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-02-27_89누2646.md` (sha256 `22d02b2d701ce94f…`).
문장 대장: `docs/vat3/ledger/89누2646.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C89Nu2646

namespace I1

/-!
## 쟁점 89누2646-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 파기환송)
[s9] 원문: "원고를 건설업을 영위하는 사업자로 볼 수 있는지의 여부를 판단하였어야 할 것이다"

**미증명** (court_undetermined): 대법원은 심리미진을 이유로 파기환송하고 사업자 여부를 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 이 사건 공사도급대금으로서 1984.5.27. 같은 해 12.6.까지 사이에 합계 금 117,300,000원을 소외 1로부터 수령한" -/
  f1 : w.supplier = some .subject

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C89Nu2646
