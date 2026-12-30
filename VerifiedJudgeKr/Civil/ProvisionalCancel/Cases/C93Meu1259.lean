import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1994-08-12 선고 93므1259 (사정변경에의한부동산가압류결정취소)

원문: precedent-kr `가사/대법원/대법원_1994-08-12_93므1259.md` (sha256 `f70b0b95bcde8fb8…`).
문장 대장: `docs/prov288/ledger/93므1259.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C93Meu1259

namespace I1

/-!
## 쟁점 93므1259-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 있다
[s11] 원문: "피보전권리인 위 위자료청구채권의 변제로 더 이상 유지할 필요가 없는 사정변경이 생겼다고 판단하고 있는바, 기록과 위의 법리에 비추어 보면 원심의 이러한 판단은 정당하다고 수긍이 되고"

**미증명** (rule_gap): [순환] 다툼은 피보전권리에 재산분할청구권이 들어가거나 가압류를 그 권리에 유용할 수 있어 변제 뒤에도 피보전권리가 남는지이다(s8·s11). claimExtinguished는 그 결론이고 그것 하나로 취소사유가 정해진다. 피보전권리가 위자료청구권뿐이고 그 채권이 모두 변제됐다는 사실에서 소멸을 끌어낼 어휘(피보전권리의 범위, 변제, 유용 금지)가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 위자료청구채권의 변제로 더 이상 유지할 필요가 없는 사정변경이 생겼다고 판단" -/
  f1 : w.ground = some .changed
  /-- [s11] 원문: "그 채권을 모두 변제받음으로써 강제집행을 취하한 이 사건에 있어서" -/
  f2 : w.circumstance = some .claimGone
  /-- [s11] 원문: "이 사건 부동산가압류" -/
  f3 : w.measure = some .attachment
  /-- [s11] 원문: "이 사건 가압류결정" -/
  f4 : w.form = some .decision

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : CancelGround w ↔ w.claimExtinguished := by
  simp only [CancelGround, hf.f1, Changed, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .claimGone
    measure := some .attachment
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C93Meu1259
