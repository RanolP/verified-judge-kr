import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2018-11-15 선고 2016두45158 (사업계획변경승인처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2018-11-15_2016두45158.md` (sha256 `52607ac5a9030b2c…`).
문장 대장: `docs/admproc21/ledger/2016두45158.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2016Du45158

namespace I1

/-!
## 쟁점 2016두45158-1 — hold-out(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s48] 원문: "이 사건 처분은 행정절차법을 위반하여 절차상 하자가 있는 처분이므로 위법하여 취소를 면할 수 없다"

**미증명** (vocab_gap): 제3자의 신청으로 사업시행자를 바꾸어 준 사업계획변경 승인을 옮길 Act가 없다. 영업자 지위승계 신고의 수리(successionAccept)와 닮았지만 신고 수리가 아니라 변경승인이고, 종전 사업시행자의 권익을 제한한다는 것과 종전 사업시행자가 사전통지의 상대방이라는 것은 이 판결에서 다툰 점이어서(s32) other의 otherAdverse로 받으면 순환이다. 생략 사유가 있다고 보기 어렵다는 s31은 원심의 법적 결론이라 든 사정이 없다는 사실로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "사업계획변경을 승인하는 이 사건 처분" -/
  f1 : w.act ≠ .contractual
  /-- [s11] 원문: "체육시설의 설치 및 이용에 관한 법률(이하 ‘체육시설법’이라 한다)에 따라 피고로부터 골프장업 사업계획을 승인받아" -/
  f2 : w.subject = .general
  /-- [s21] 원문: "2014. 2. 28." -/
  f3 : w.dispDate = 20140228
  /-- [s31] 원문: "코리핸랜드에 대하여 행정절차법에서 정한 사전통지를 하거나 의견제출의 기회를 부여하였음을 인정하기 어렵고" -/
  f4 : w.noticed = false
  /-- [s31] 원문: "사전통지를 하거나 의견제출의 기회를 부여하였음을 인정하기 어렵고" -/
  f5 : w.opinionChance = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Disposition w ∧ 19980101 ≤ w.dispDate ∧ ¬ ExcludedSubject w ∧ ¬ NoticeDone w ∧ w.opinionChance = false := by
  refine ⟨hf.f1, by simp [hf.f3], by simp [ExcludedSubject, hf.f2], ?_, hf.f5⟩
  intro h; simp [NoticeDone, hf.f4] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .other
    dispDate := 20140228 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2016Du45158
