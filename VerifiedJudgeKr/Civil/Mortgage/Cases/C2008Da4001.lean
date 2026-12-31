import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2009-02-26 선고 2008다4001 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2009-02-26_2008다4001.md` (sha256 `ef90df0a07b89a6e…`).
원심: 의정부지방법원 2007-12-13 선고 2007나6070, precedent-kr `민사/하급심/의정부지방법원_2007-12-13_2007나6070.md` (sha256 `66581699b0e77b85…`).
제1심: 의정부지방법원 2007-06-05 선고 2006가단75924, precedent-kr `민사/하급심/의정부지방법원_2007-06-05_2006가단75924.md` (sha256 `c3bc38230c65de81…`).
문장 대장: `docs/mort360/ledger/2008다4001.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2008Da4001

namespace I1

/-!
## 쟁점 2008다4001-1 — 보정용

법원의 결론: 최고액을 넘는 채권도 근저당권자가 배당받는다
[s8] 원문: "이러한 원심 판단에는 근저당권의 채권최고액을 초과하는 채권액에 대한 배당에 관한 법리를 오해함으로써 판결 결과에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: excess
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "매각대금 중 근저당권의 채권최고액" -/
  f1 : w.kind = some .keun
  /-- [s8] 원문: "근저당권자의 채권최고액을 초과하는 채무" -/
  f2 : w.overMax = some true
  /-- [s8] 원문: "매각대금 중 근저당권의 채권최고액 및 다른 배당요구채권에 배당하고 남은 잔여금을 근저당권자의 채권최고액을 초과하는 채무의 변제에 충당하지 아니하고 근저당권설정자에게 배당한" -/
  f3 : w.rivals = some false
  /-- [제1심 의정부지방법원 2007-06-05 선고 2006가단75924 · b9] 원문: "피고 소유의 포천시 영중면 양문리 (지번 생략) 공장용지 991㎡ 및 위 지상 철근콘크리트조 평슬래브지붕 2층 공장 및 사무실, 식당 1층 345.60㎡, 2층 244.50㎡(이하 이 사건 부동산이라 한다)에 관하여 2003. 10. 2. 채권최고액 117,000,000원으로 설정된 근저당권에 기하여 피고에 대한 136,553,609원을 청구채권으로 하는 부동산임의경매개시신청을 하여"
  상급심에서 파기·배척되지 않음: 제1심의 다툼 없는 사실(b10)이고 원심이 제1심 이유를 그대로 인용했다(a10, a11). 대법원이 파기한 것은 최고액을 넘는 채권에 대한 배당의 법리뿐이다(s8). -/
  f4 : w.party = some .debtorSettlor

theorem holding (w : World) (hf : Findings w) : ExcessToMortgagee w := by
  exact ⟨hf.f1, Or.inl hf.f2, hf.f4, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    overMax := some true
    rivals := some false
    party := some .debtorSettlor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2008Da4001
