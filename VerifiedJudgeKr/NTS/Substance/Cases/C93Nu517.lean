import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1993-09-24 선고 93누517 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-09-24_93누517.md` (sha256 `79cb08db9fb0d37c…`).
문장 대장: `docs/nts14/ledger/93누517.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C93Nu517

namespace I2

/-!
## 쟁점 93누517-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "신의성실의 원칙이나 금반언의 원칙에 위배되는 것이라고는 볼 수 없다"

**미증명** (court_undetermined): 형 앞 등기가 명의신탁인지(증여인지)가 확정되지 않았다. 대법원은 "명의신탁등기로서 밝혀졌다면"이라고 가정하고 신의칙 위반만 부정해 파기환송했다. 옛 값(lawful)과 다르게 결론 없음으로 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1985.9.4. 그 형인 소외 4 앞으로 소유권이전등기" -/
  f1 : .holder ∈ w.titled

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C93Nu517
