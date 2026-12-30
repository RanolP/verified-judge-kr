import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2000-02-11 선고 99다50064 (가압류이의)

원문: precedent-kr `민사/대법원/대법원_2000-02-11_99다50064.md` (sha256 `55e5934e4159629a…`).
문장 대장: `docs/prov288/ledger/99다50064.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C99Da50064

namespace I1

/-!
## 쟁점 99다50064-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s10] 원문: "원심의 위와 같은 조치는 위 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 제소명령의 기간이 지났다고 인정한 사실 구절과 송달일·기간의 길이가 이 판결문에 없다(원심의 인정을 "판시와 같은 사실"이라고만 한다). 소각하가 확정됐다는 사실만으로는 규칙의 기간 경과(PeriodOver)가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "채무자의 제소기간의 도과를 이유로 한 이 사건 가압류이의신청" -/
  f1 : w.ground = some .order
  /-- [s8] 원문: "이 사건 가압류이의신청" -/
  f2 : w.remedy = some .objection
  /-- [s8] 원문: "채무자의 제소기간의 도과를 이유로 한 이 사건 가압류이의신청" -/
  f3 : w.applicant = some .debtor
  /-- [s8] 원문: "당초의 제소명령에 응하여 채권자가 제기한 본안소송에서 소각하 판결이 선고되어 그 판결이 확정되고" -/
  f4 : w.suitState = some .dismissed
  /-- [m1] 원문: "민사소송법 제705조" -/
  f5 : w.citedAct = some .procedure

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.periodOver = some true → CancelGround w := by
  intro h
  simp only [CancelGround, hf.f1]
  exact Or.inr ⟨hf.f5, Or.inl h, Or.inl (by simp [NoLiveSuit, hf.f4])⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .order
    remedy := some .objection
    applicant := some .debtor
    suitState := some .dismissed
    citedAct := some .procedure }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C99Da50064
