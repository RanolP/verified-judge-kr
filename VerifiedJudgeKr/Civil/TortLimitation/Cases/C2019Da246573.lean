import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2020-04-09 선고 2019다246573 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2020-04-09_2019다246573.md` (sha256 `4aee7495a57c851c…`).
문장 대장: `docs/tort766/ledger/2019다246573.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2019Da246573

namespace I1

/-!
## 쟁점 2019다246573-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s21] 원문: "3년의 단기소멸시효 기간이 도과되기 전에 이 사건 소를 제기함으로써 소멸시효는 완성되지 않았다고 할 것이므로"

**미증명** (no_facts): ¬ ShortLapsed w를 내려면 '안 날이 자료철을 열람·등사한 날보다 앞서지 않는다'는 판단이 필요하다. 판결문은 진실규명결정이 통지되었다거나 당시 그 내용을 알았다고 볼 증거가 없다(s19)고 하고 곧바로 결론 문장(s21)에서 '진상규명결정을 알게 된 날로부터 3년 … 도과되기 전에 소를 제기'했다고 할 뿐, 안 날을 열람·등사일로 특정하는 구절이 결론 문장과 따로 있지 않다. s21의 그 구절을 판단 전제로 받으면 결론을 그대로 전제하는 것이 된다. 소 제기일의 날짜도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "과거사정리위원회는 2008. 6. 24. 원고들의 아버지인 소외인을 포함한 35명을 전남 동부지역 민간인 희생사건의 희생자로 확인하는 내용의 진실규명결정을 하였다" -/
  f1 : w.truthFindingDate = some 20080624
  /-- [s20] 원문: "원고들은 2016. 12. 국가기록원 서울기록관에서 전남 동부지역 민간인 희생사건의 자료철을 열람·등사하였고 그로부터 3년 이내에 이 사건 소를 제기하였다" -/
  f2 : ∃ d c, 20161201 ≤ d ∧ d ≤ 20161231 ∧ w.claimDate = some c ∧ c ≤ addYears d 3

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    truthFindingDate := some 20080624
    claimDate := some 20170101 }

theorem consistent : Findings model := by
  exact ⟨rfl, 20161201, 20170101, by decide, by decide, rfl, by decide⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2019Da246573
