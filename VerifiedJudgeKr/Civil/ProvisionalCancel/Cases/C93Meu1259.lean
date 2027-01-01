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

이 판결이 스스로 세운 법리로 증명함: paid_no_diversion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 위자료청구채권의 변제로 더 이상 유지할 필요가 없는 사정변경이 생겼다고 판단" -/
  f1 : w.ground = some .changed
  /-- [s11] 원문: "위자료청구채권에 대하여 피신청인 일부승소의 가집행선고부 판결을 받은 후 위 가압류에 기한 본압류절차인 강제집행에 착수하였다가 그 채권을 모두 변제받음으로써 강제집행을 취하한" -/
  f2 : w.circumstance = some .securedPaid

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이 사건 가압류의 피보전권리는 피신청인의 신청인에 대한 이혼에 따른 위자료청구권뿐이고 재산분할청구권은 이에 포함되지 아니한다고 본 원심판단은 정당하고" -/
  a1 : w.onlyPaidSecured

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CancelGround w := by
  simp [CancelGround, hf.f1, Changed, hf.f2, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .securedPaid
    onlyPaidSecured := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C93Meu1259
