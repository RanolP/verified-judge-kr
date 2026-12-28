import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2012-12-13 선고 2011두29144 (유원시설업허가처분등취소)

원문: precedent-kr `일반행정/대법원/대법원_2012-12-13_2011두29144.md` (sha256 `a545e40615f7d116…`).
문장 대장: `docs/admproc21/ledger/2011두29144.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2011Du29144

namespace I1

/-!
## 쟁점 2011두29144-1 — 검증용(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s24] 원문: "원심의 위와 같은 판단은 정당하고, 거기에 상고이유의 주장과 같은 채증법칙위반, 행정절차의 상대방 등 행정절차법에 관한 법리오해 등으로 판결 결과에 영향을 미친 위법이 없다"

**미증명** (other): 순환: 피고가 든 예외 사유(성질상 의견청취가 명백히 불필요함)를 배척한 것이 이 판결에서 다툰 결론이라 natureUseless의 부정을 전제로 받지 않았다. 신고수리일과 청문을 하지 않았다는 구절도 없어 적용 시기와 의견제출 본문 위반은 나오지 않는다. 사전통지의 본문 위반만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "이 사건 신고수리가 종전의 유원시설업자 또는 체육시설업자인 원고" -/
  f1 : w.act = .successionAccept
  /-- [s23] 원문: "종전의 유원시설업자 또는 체육시설업자인 원고" -/
  f2 : w.person = .formerOperator
  /-- [s23] 원문: "종전의 유원시설업자 또는 체육시설업자인 원고" -/
  f3 : w.subject = .general
  /-- [s23] 원문: "행정절차법에 따른 사전통지 등의 절차를 거치지 아니하여" -/
  f4 : w.noticed = false
  /-- [s23] 원문: "의견제출의 기회를 제공하였다는 점을 인정할 증거가 없다" -/
  f5 : w.opinionChance = false
  /-- [s23] 원문: "이 사건 신고수리가 행정절차법 제21조 제4항 제3호 및 제22조 제4항에서 정하는 ‘당해 행정처분의 성질상 의견청취가 명백히 불필요하다고 인정될 만한 상당한 이유가 있는 경우’에 해당한다는 피고와 피고보조참가인의 주장" -/
  f6 : w.grounds = [.nature]

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoticeLacking w := by
  exact ⟨by simp [Adverse, hf.f1, hf.f2], Or.inr (Or.inr ⟨hf.f1, hf.f2⟩), by simp [NoticeDone, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .successionAccept
    person := .formerOperator
    grounds := [.nature] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2011Du29144
