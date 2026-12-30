import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 서울행정법원 2003-06-13 선고 2003구합3710 (퇴직연금일시금액지급처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2003-06-13_2003구합3710.md` (sha256 `4e534afeb2159f0c…`).
문장 대장: `docs/opens65/ledger/2003구합3710.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2003GuHap3710

namespace I1

/-!
## 쟁점 2003구합3710-1 — 검증용(사후 검증)

법원의 결론: 급여 감액사유에 해당하지 않는다
[s31] 원문: "원고는 공무원연금법 제64조 제1항 제2호 소정의 '징계에 의하여 파면된 때'에 해당하는 자라고 할 수 없다"

**미증명** (rule_conflict): 규칙은 파면처분이 취소·무효로 되지 않았으면 제2호에 해당한다고 하므로 이 사실에서는 법원과 반대로 Ground가 나온다. 법원은 징계사유가 인정되는 파면만 제2호에 든다고 한정해석하고(s30), 무죄가 확정되어 징계사유가 인정되지 않는다고 보았다(s31). 규칙에는 이 한정해석도, 징계사유인 혐의에 무죄가 확정된 사실을 담을 필드도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1976. 7. 28. 공무원으로 임용된 후" -/
  f1 : w.scheme = some .civil
  /-- [s9] 원문: "1976. 7. 28. 공무원으로 임용된 후" -/
  f2 : w.hiredOn = some 19760728
  /-- [s13] 원문: "원고가 파면처분을 받았다는 이유로" -/
  f3 : w.reason = some .expulsion
  /-- [s10] 원문: "2000. 3. 20. 제3자뇌물취득을 이유로 원고를 파면하였다" -/
  f4 : w.expelledOn = some 20000320

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .civil
    hiredOn := some 19760728
    reason := some .expulsion
    expelledOn := some 20000320 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2003GuHap3710
