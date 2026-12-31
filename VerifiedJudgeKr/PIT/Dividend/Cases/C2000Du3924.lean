import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2001-12-28 선고 2000두3924 (원천징수분법인세액부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-12-28_2000두3924.md` (sha256 `498137b1f83487ea…`).
문장 대장: `docs/pit17/ledger/2000두3924.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2000Du3924

namespace I1

/-!
## 쟁점 2000두3924-1 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s8] 원문: "원화를 기준으로 의제배당소득금액을 산정한다 하여 실질과세의 원칙에 반하거나 투자 원본을 침해한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: krw
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "비거주자인 일본국 판신관광 주식회사" -/
  f1 : w.foreignHolder = true
  /-- [s8] 원문: "의제배당소득금액을 산정함에 있어 자본감소로 인하여 취득하는 금전" -/
  f2 : w.event = some .reduction
  /-- [s9] 원문: "1995 사업연도 의제배당소득에 관한 이 사건" -/
  f3 : w.incomeYear = some 1995

theorem holding (w : World) (hf : Findings w) : KrwBasis w := by
  exact ⟨hf.f1, Or.inl hf.f2, Or.inr ⟨_, hf.f3, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    foreignHolder := true
    event := some .reduction
    incomeYear := some 1995 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Dividend.Cases.C2000Du3924
