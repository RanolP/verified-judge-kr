import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2019-06-27 선고 2016두841 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-06-27_2016두841.md` (sha256 `939e1f279e30a786…`).
문장 대장: `docs/nts14/ledger/2016두841.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2016Du841

namespace I2

/-!
## 쟁점 2016두841-2 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s27] 원문: "5% 제한세율을 적용하여야 한다고 주장하는 것은"

**미증명** (rule_gap): 한·독 조약 §27②의 "적정한 경제적 이유 없음"과 "주요한 목적"이 다툼 자체다. 그 판단을 받으면 곧 결론이고, 사업활동·자금·배당 사실에서 끌어내는 일반 법리는 "종합"하라는 것뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "독립된 인적 구성원이 없었을 뿐 아니라" -/
  f1 : w.holderNoStaff
  /-- [s21] 원문: "자금을 모두 TMW로부터 제공받았다" -/
  f2 : .behind ∈ w.funded
  /-- [s22] 원문: "곧바로 TMW에 지급하였다" -/
  f3 : .behind ∈ w.received
  /-- [s20] 원문: "2003. 6." -/
  f4 : w.date = some 20030601

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    funded := [.behind],
    received := [.behind],
    holderNoStaff := True,
    date := some 20030601 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2016두841-3 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s26] 원문: "15% 제한세율의 적용을 배제할 수는 없다"

**미증명** (rule_gap): 한·독 조약 §27②의 "적정한 경제적 이유 없음"과 "주요한 목적"이 다툼 자체다. 그 판단을 받으면 곧 결론이고, 사업활동·자금·배당 사실에서 끌어내는 일반 법리는 "종합"하라는 것뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "총 29건의 투자를 진행하여" -/
  f1 : .behind ∈ w.operated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    operated := [.behind] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Substance.Cases.C2016Du841
