import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 1985-10-08 선고 85누140 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-10-08_85누140.md` (sha256 `1c7ce1a62506b7c4…`).
문장 대장: `docs/vat21/ledger/85누140.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C85Nu140

namespace I1

/-!
## 쟁점 85누140-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s24] 원문: "위 법조의 영세율적용에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 국내사업장이 있다는 이유만으로 영세율을 배제한 원심을 파기환송했다. 국내사업장을 거치지 않은 직접 공급인지와 대금 수령 방법은 환송심에서 심리할 사항이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1980년도부터 1982년도까지" -/
  f1 : w.supplyYear = some 1980

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 1980 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.ZeroRate.Cases.C85Nu140
