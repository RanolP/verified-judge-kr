import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2017-02-15 선고 2015두46963 (증여세부과처분취소(교차증여를 직접증여로 재구성하여 한 증여세부과처분의 취소를 구하는 사건))

원문: precedent-kr `세무/대법원/대법원_2017-02-15_2015두46963.md` (sha256 `ead78098206fce56…`).
문장 대장: `docs/nts14/ledger/2015두46963.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2015Du46963

namespace I1

/-!
## 쟁점 2015두46963-1 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s31] 원문: "이 사건 처분이 적법하다고 판단한 결론은 정당하다"

**미증명** (rule_gap): 교차증여를 직접증여로 재구성할 수 있는지(구 상증세법 §2④의 부당한 감소)가 다툼이다. 둘 이상의 행위라는 점은 사실로 자명해, 부당성 판단 하나를 받으면 곧 결론이다. 법리는 목적·경위·다른 합리적 이유·시간 간격을 "종합"하라고만 한다. 증여세 감경 목적 약정 사실은 어휘에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "2010. 12. 30." -/
  f1 : w.date = some 20101230

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 20101230 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2015Du46963
