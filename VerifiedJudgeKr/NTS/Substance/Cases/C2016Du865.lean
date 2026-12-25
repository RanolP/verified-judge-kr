import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2019-07-11 선고 2016두865 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-07-11_2016두865.md` (sha256 `15a60fb71c945cf1…`).
문장 대장: `docs/nts14/ledger/2016두865.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2016Du865

namespace I2

/-!
## 쟁점 2016두865-2 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s27] 원문: "15% 제한세율의 적용을 배제할 수는 없다"

**미증명** (rule_gap): 한·독 조약 §27②의 "적정한 경제적 이유 없음"과 "주요한 목적"이 다툼 자체다. 그 판단을 받으면 곧 결론이고, 사업활동·자금·배당 사실에서 끌어내는 일반 법리는 "종합"하라는 것뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "총 29건의 투자를 진행하여" -/
  f1 : .behind ∈ w.operated
  /-- [s22] 원문: "2003. 3." -/
  f2 : w.date = some 20030301

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    operated := [.behind],
    date := some 20030301 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C2016Du865
