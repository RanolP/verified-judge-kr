import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 부산고등법원(창원) 2014-10-01 선고 2013르158_본소_2013르165_반소 (혼인의취소·이혼등)

원문: precedent-kr `가사/하급심/부산고등법원(창원)_2014-10-01_2013르158_본소_2013르165_반소.md` (sha256 `2759655f212ec522…`).
문장 대장: `docs/parent847/ledger/2013르158_본소_2013르165_반소.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2013Reu158_BonSo_2013Reu165_BanSo

namespace I1

/-!
## 쟁점 2013르158_본소_2013르165_반소-1 — 보정용

법원의 결론: 제소기간을 지켰거나 기간 제한이 없다
[s59] 원문: "원고가 이 사건 소 제기로부터 6개월 이전에 피고에게 위 사유가 있음을 알았다고 인정할 증거가 없으므로, 피고의 이 부분 주장은 이유 없다."

**미증명** (rule_gap): 법원은 제척기간 도과의 증명책임이 피고에게 있고 원고가 소 제기 6개월 전에 사유를 알았다는 증거가 없다는 이유로 기간이 지나지 않았다고 했다(s59). 규칙의 Timely는 안 날의 하한이나 사유가 생긴 날이라는 적극적 사실을 요구하고 이 증명책임 법리를 담고 있지 않다. 판결문에도 사유를 안 날의 하한이 될 날짜가 없다(재검사 결과를 '한참 후에' 알았다고만 했다, s43).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s74] 원문: "본소 주위적 청구인 혼인의 취소" -/
  f1 : w.suit = some .marriageCancel
  /-- [s60] 원문: "부부생활을 계속할 수 없는 악질 기타 중대한 사유가 있었음에도, 원고는 이를 알지 못한 채" -/
  f2 : w.ground = some .grave
  /-- [s34] 원문: "원고와 피고는 2011. 1. 3. 혼인신고를 마친 법률상의 부부" -/
  f3 : w.marriedOn = some 20110103
  /-- [s63] 원문: "이 사건 소장 부본 송달일 다음날인 2012. 6. 28." -/
  f4 : w.filedBy = some 20120627

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : clockOf w = some .grave := by
  simp [clockOf, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .marriageCancel
    ground := some .grave
    marriedOn := some 20110103
    filedBy := some 20120627 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2013Reu158_BonSo_2013Reu165_BanSo
