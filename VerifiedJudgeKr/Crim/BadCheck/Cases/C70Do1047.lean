import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1970-07-21 선고 70도1047 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1970-07-21_70도1047.md` (sha256 `d61b0f6a6c3f0117…`).
문장 대장: `docs/badcheck2/ledger/70도1047.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C70Do1047

namespace I1

/-!
## 쟁점 70도1047-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s11] 원문: "피고인은 본건 각 발행의 수표가 부도될 것이라는 것을 예측하였던 것이라고 보여짐에도 불구하고 피고인에게 본건 범행에 대한 범의가 없었다 하여 피고인에 대하여 무죄를 선고하였음은 채증법칙의 위배의 위법을 저질었다"

**미증명** (other): 순환: 부도의 예견이 다툰 점인데, 예견했다는 것은 이 법원의 결론 구절로만 받을 수 있다. 회사 부채 등의 사정에서 예견을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "그 각 수표상 그것을 발행한 위 회사의 대표자로 기재되어 있었다" -/
  f1 : w.role = some .corpSigner
  /-- [s11] 원문: "본건 수표가 예금부족으로 지급되지 아니하고" -/
  f2 : w.refusal = some .shortFunds
  /-- [s11] 원문: "수표를 작성 발행케 하였던 것이라는 사실" -/
  f3 : w.act = some .delivered

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w ∧ RefusedForListedCause w := by
  exact ⟨by simp [Drawer, hf.f1], hf.f3, Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpSigner
    refusal := some .shortFunds
    act := some .delivered }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C70Do1047
