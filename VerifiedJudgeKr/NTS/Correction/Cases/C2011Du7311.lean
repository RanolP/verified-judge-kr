import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2013-07-11 선고 2011두7311 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-07-11_2011두7311.md` (sha256 `8e6dd447d22a34a5…`).
문장 대장: `docs/nts22/ledger/2011두7311.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2011Du7311

namespace I1

/-!
## 쟁점 2011두7311-1 — 보정용

법원의 결론: 두 처분은 별개라 앞 처분이 뒤 처분에 흡수되지 않는다
[s19] 원문: "2007. 3. 6.자 징수처분이 이 사건 2008. 5. 14.자 징수처분에 흡수되어 독립한 존재가치를 잃는다고 볼 수 없고"

**미증명** (rule_gap): 일반 법리(s10)는 납세의무 단위를 달리하는 두 징수처분은 별개라는 것까지다. 양도 주식 부분이 다르면 단위가 다르다는 것은 s18의 이 사건 판단에만 있고 조문 규칙이 없다. s36은 수령자가 누구인지는 단위를 가르는 본질 요소가 아니라고 하므로, 귀속자별 지분 표기가 다르다는 것만으로 끌어낼 수도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "334,459,577,000원 × 26.56%(= 21.32% + 5.24%) × 10%" -/
  f1 : w.firstShares = ["소외 10 회사 귀속 21.32%", "AOF 귀속 5.24%"]
  /-- [s17] 원문: "홍콩 법인인 소외 13 회사에 귀속된 부분(6.38%)" -/
  f2 : w.secondShares = ["소외 13 회사 귀속 6.38%"]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    firstShares := ["소외 10 회사 귀속 21.32%", "AOF 귀속 5.24%"]
    secondShares := ["소외 13 회사 귀속 6.38%"] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C2011Du7311
