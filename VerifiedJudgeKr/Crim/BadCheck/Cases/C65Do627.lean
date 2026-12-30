import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1965-09-21 선고 65도627 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1965-09-21_65도627.md` (sha256 `c2da8546dd8fd604…`).
문장 대장: `docs/badcheck2/ledger/65도627.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C65Do627

namespace I1

/-!
## 쟁점 65도627-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "예금부족으로 지급거절될 결과를 예견한 여부 즉 범의에 관한 사항은 전연 판시함이 없이"

**미증명** (court_undetermined): 결과의 예견이 있었는지를 원심이 심리·판시하지 않았다고 하여 파기환송했다. 죄의 성립 여부는 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "제2조 제4호의 예금부족으로 정시기일에 지급되지 아니한 수표" -/
  f1 : w.charge = .oldShort
  /-- [s10] 원문: "(가)의 수표가 먼저 정시되었다가 예금부족으로 지급이 거절되고" -/
  f2 : w.refusal = some .shortFunds
  /-- [s10] 원문: "각 수표를 발행하였던 것이라는 사실을 확정한" -/
  f3 : w.act = some .delivered

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Issued w ∧ w.refusal = some .shortFunds := by
  exact ⟨hf.f3, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .oldShort
    refusal := some .shortFunds
    act := some .delivered }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C65Do627
