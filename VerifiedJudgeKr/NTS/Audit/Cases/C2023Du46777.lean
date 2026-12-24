import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2025-02-13 선고 2023두46777 (각하재결취소청구)

원문: precedent-kr `세무/대법원/대법원_2025-02-13_2023두46777.md` (sha256 `fb8df84e8d5cc58f…`).
문장 대장: `docs/nts81/ledger/2023두46777.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2023Du46777

namespace I1

/-!
## 쟁점 2023두46777-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s32] 원문: "이 사건 재결에는 원처분에 없는 고유한 하자가 있다고 볼 여지가 있다"

**미증명** (court_undetermined): 쟁점은 각하 재결의 고유한 위법이다. 법원은 과세예고통지 생략 처분이 특별한 사정이 없는 한 위법하고, 무효로 인정되면 납세고지 효력이 없다고 하면서(s31) '여지가 있다'고만 하고(s32) 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "부가가치세 부과처분" -/
  f1 : w.dispTax = .vat
  /-- [s31] 원문: "부가가치세 부과처분" -/
  f2 : w.disposition = .assessment
  /-- [s31] 원문: "과세예고통지를 생략한 채 이루어진" -/
  f3 : w.noPreNotice = true
  /-- [s31] 원문: "3개월 이하임을 이유로" -/
  f4 : w.noticeRaised = some [.limitation]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispTax := .vat
    disposition := .assessment
    noPreNotice := true
    noticeRaised := some [.limitation] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2023Du46777
