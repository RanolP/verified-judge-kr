import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2004-01-27 선고 2002두11011 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-01-27_2002두11011.md` (sha256 `682d5781dc0faa92…`).
문장 대장: `docs/nts26/ledger/2002두11011.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2002Du11011

namespace I1

/-!
## 쟁점 2002두11011-1 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s8] 원문: "이러한 원심의 사실인정과 판단은 옳은 것으로 수긍이 가고"

**미증명** (no_facts): 제1항 기간이 지난 뒤의 처분(Expired w)을 끌어내려면 1992 사업연도 법인세의 신고기한(기산일)이 있어야 하는데 판결문에 그 날짜가 없다(사업연도의 시기·종기도 없다). "부과할 수 있는 날로부터 5년의 부과제척기간이 경과한 후의 처분"이라는 구절은 결론 자체여서 전제로 받지 않았다. 심판결정(1999. 3. 12.)의 확정일도 없다. 심판 대상과 다른 과세기간이어서 쟁송 특례를 쓸 수 없다는 점과, 1995. 1. 1. 전 기산분이면 법인세의 기간이 5년이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1992. 귀속 법인세로 44,682,510원을 증액경정하는 이 사건 처분을 한 사실" -/
  f1 : w.tax = .corporate
  /-- [s7] 원문: "1992. 귀속 법인세로 44,682,510원을 증액경정하는 이 사건 처분을 한 사실" -/
  f2 : w.levy = .principal
  /-- [s7] 원문: "이 사건 기술개발준비금을 1992 사업연도의 익금에 다시 산입한 결과 1992. 귀속 법인세로 44,682,510원을 증액경정하는 이 사건 처분을 한 사실" -/
  f3 : w.liable = .taxpayer
  /-- [s7] 원문: "이에 피고는 1999. 5. 19. 이 사건 기술개발준비금을 1994 사업연도의 익금산입에서 제외함으로써" -/
  f4 : w.assessed = 19990519
  /-- [s7] 원문: "이 사건 국세심판의 대상은 1994. 귀속 법인세부과처분에 한정되고" -/
  f5 : w.rulingSamePeriod = false
  /-- [s7] 원문: "1994. 귀속 법인세의 과세표준과 세액을 경정하라는 심판결정을 하였고" -/
  f6 : w.rulingGranted = true
  /-- [s7] 원문: "원고가 피고를 상대로 이 사건 기술개발준비금을 1994 사업연도의 익금에 산입한 것은 부당하다고 주장하면서 국세심판소에 1994. 귀속 법인세부과처분의 취소를 구하는 심판청구를 한 결과" -/
  f7 : w.rulingParty = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ RulingSpecial w ∧ (∀ d, 19850101 ≤ d → d < 19950101 → Period w d 5) := by
  refine ⟨not_rulingSpecial_of_other_period w hf.f5, ?_⟩
  intro d h1 h2
  exact .enumerated hf.f3 (Or.inl hf.f2) (Or.inr (Or.inl hf.f1)) h1 h2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    assessed := 19990519
    rulingGranted := true
    rulingParty := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2002Du11011
