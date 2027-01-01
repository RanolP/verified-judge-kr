import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1993-10-12 선고 92다21692 (주주총회결의등부존재확인)

원문: precedent-kr `민사/대법원/대법원_1993-10-12_92다21692.md` (sha256 `2304e0511b217a17…`).
문장 대장: `docs/shmeet376/ledger/92다21692.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C92Da21692

namespace I1

/-!
## 쟁점 92다21692-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s13] 원문: "원고의 제1차결의의 부존재 또는 무효확인청구는 과거의 법률관계 또는 권리관계의 확인을 구하는 것에 불과하여 확인의 이익이 없는 부적법한 것"

**미증명** (other): 순환: 후임을 선임한 제2차결의에 부존재·무효 사유가 있는지가 바로 다툼(상고이유 제3점)이어서 ¬ successorDefective를 법원의 판단에서 받지 않았다. 제2차결의의 하자를 원자 사실로 풀어(쟁점 2) 여기에 이을 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "1988.4.7.자 피고 회사의 임시주주총회결의(이하 제1차결의라 한다)" -/
  f1 : w.meetingDate = some 19880407
  /-- [s13] 원문: "그 주주총회가 개최된 바 없이 허위의 주주들에 의하여 개최된 것처럼 가장된 것" -/
  f2 : w.held = some false
  /-- [s13] 원문: "제1차결의에 의하여 선임된 이사 및 감사를 모두 해임하고" -/
  f3 : w.officersLeft = some true
  /-- [s13] 원문: "새로 소외 1, 소외 3, 소외 4, 소외 5, 소외 13을 이사로, 소외 6을 감사로 선임하는 결의(이하 제2차결의라 한다)를 하였고" -/
  f4 : w.successorsElected = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.successorDefective → NoInterest w := by
  intro h
  exact ⟨hf.f3, hf.f4, Or.inr h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 19880407
    held := some false
    officersLeft := some true
    successorsElected := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92다21692-2 — hold-out(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s17] 원문: "주주총회소집절차상의 하자는 주주총회결의의 부존재 또는 무효사유가 아니라 단순한 취소사유에 불과하다"

이 판결이 스스로 세운 법리로 증명함: minor_defects
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "제2차주주총회가 개최되어 출석주주들의 만장일치로 위와 같은 내용의 제2차결의가 이루어지고" -/
  f1 : w.held = some true
  /-- [s16] 원문: "부산지방법원 울산지원으로부터 상법 제366조 제2항의 규정에 따른 임시주주총회소집허가결정을 받아" -/
  f2 : w.convenor = some .courtPermitted
  /-- [s16] 원문: "피고 회사의 종전의 발행주식 총수 40,000주 중 3,500주의 보유자인 원고와 위 증자결의에 의하여 발행된 신주 50,000주의 보유자중 위 소외 7 및 소외 9에게는 총회소집통지를 하지 아니하여" -/
  f3 : w.noticeScope = some .someOmitted
  /-- [s16] 원문: "이 사건 제2차결의 당시 피고 회사의 적법한 발행주식 총수는 40,000주" -/
  f4 : w.total = some 40000
  /-- [s16] 원문: "36,500주의 보유자들인 위 소외 1 등 주주 6인과 판시와 같이 위 소외 7로부터 주식 18,000주를 신탁적으로 양수받은 소외 14가 소집통지를 받고 출석한 가운데" -/
  f5 : w.present = some 36500
  /-- [s16] 원문: "출석주주들의 만장일치로 위와 같은 내용의 제2차결의가 이루어지고" -/
  f6 : w.votesFor = some 36500

theorem holding (w : World) (hf : Findings w) : MinorDefectOnly w := by
  exact ⟨Or.inr hf.f2, hf.f1, hf.f3, 40000, 36500, hf.f4, hf.f5, hf.f6, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    held := some true
    convenor := some .courtPermitted
    noticeScope := some .someOmitted
    total := some 40000
    present := some 36500
    votesFor := some 36500 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 92다21692-3 — hold-out(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s20] 원문: "위 제3, 4차결의는 원고에 대한 소집통지없이 주주총회가 개최된 하자가 있을 뿐 원고주장과 같이 그 결의가 존재한다고 볼 수 없을 정도로 총회의 소집절차 또는 결의방법에 중대한 하자가 있다 할 수 없다"

**미증명** (other): 순환: 제3차총회를 소집한 소외 1과 제4차총회를 소집한 소외 15가 대표이사인지는 제2차결의의 효력에 달려 있고 원고가 그것을 다투었다. 그래서 convenor = authorized를 받지 않았다. 앞 결의의 효력에서 소집권자의 지위를 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "위 각 주주총회를 개최함에 있어서" -/
  f1 : w.held = some true
  /-- [s20] 원문: "피고 회사의 주식 중 3,500주를 보유하고 있는 원고에게 소집통지를 보내지 아니한 사실은 이를 인정할 수 있으나" -/
  f2 : w.noticeScope = some .someOmitted

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.convenor ≠ some .noAuthority → ¬ NonexistGround w := by
  intro h
  simp [NonexistGround, hf.f1, hf.f2, h]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    held := some true
    noticeScope := some .someOmitted }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.ShareholderMeeting.Cases.C92Da21692
