import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2015-09-15 선고 2014두2522 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-09-15_2014두2522.md` (sha256 `4c573e43016d0dd6…`).
원심: 광주고등법원 2014-01-08 선고 2013누125, precedent-kr `세무/하급심/광주고등법원_2014-01-08_2013누125.md` (sha256 `b6814f8d49bbeab8…`).
제1심: 제주지방법원 2013-07-17 선고 2011구합772, precedent-kr `세무/하급심/제주지방법원_2013-07-17_2011구합772.md` (sha256 `cc38670d30997908…`).
문장 대장: `docs/nts26/ledger/2014두2522.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2014Du2522

namespace I1

/-!
## 쟁점 2014두2522-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s12] 원문: "이러한 원심의 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 한 쟁점이 2001~2008년 귀속분을 모두 다루는데, 기산일을 말하는 구절은 2001~2003년 귀속분(b54, "2012. 6. 1., 2013. 6. 1. 및 2014. 6. 1.까지")뿐이고 2004~2008년 귀속분은 대법원·원심·제1심에 없다. 한 해만 골라 증명하지 않는다(rules_notes). 부정행위 포탈(a1, a2)에 따라 10년 기간이 된다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고가 납부하여야 할 소득세액을 산정하였다" -/
  f1 : w.tax = .income
  /-- [s14] 원문: "원고가 채무자들로부터 얻은 과세연도별 이자수입을 인정한 다음, 이를 기초로 원고가 납부하여야 할 소득세액을 산정하였다" -/
  f2 : w.liable = .taxpayer
  /-- [제1심 제주지방법원 2013-07-17 선고 2011구합772 · b16] 원문: "피고는 2010. 10. 4. 원고에게 같은 달 31.을 납부기한으로 하여"
  상급심에서 파기·배척되지 않음: 상고이유는 부정행위 해당 여부와 이자수입 산정만 다투었다(s8-s15). -/
  f3 : w.assessed = 20101004
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.regime = none
  /-- [제1심 제주지방법원 2013-07-17 선고 2011구합772 · b16] 원문: "종합소득세 합계 776,876,000원(가산세 포함)을 부과하였다"
  상급심에서 파기·배척되지 않음: 상고이유는 부정행위 해당 여부와 이자수입 산정만 다투었다(s8-s15). -/
  f5 : w.levy = .principal

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "구 국세기본법 제26조의2 제1항 제1호의 사기 기타 부정한 행위에 해당한다고 판단하였다" -/
  a1 : w.fraudAct
  /-- [제1심 제주지방법원 2013-07-17 선고 2011구합772 · b54] 원문: "원고의 위와 같은 소득세 포탈"
  상급심이 수긍함: [s12] "이러한 원심의 판단은 정당한 것으로 수긍할 수 있고" -/
  a2 : w.evaded

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ d, 19950101 ≤ d → Period w d 10 := by
  intro d hd
  refine .fraud hf.f2 (Or.inl hf.f5) (by simp [IG, hf.f1]) hd (by simp [Plain, hf.f4]) (Or.inl ⟨ha.a1, ha.a2, fun h => by rw [hf.f1] at h; cases h⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fraudAct := True
    evasion := .assessed True
    assessed := 20101004 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial, trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2014Du2522
