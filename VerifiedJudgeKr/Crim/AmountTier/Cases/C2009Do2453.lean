import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2011-05-26 선고 2009도2453 (뇌물수수[변경된죄명:특정범죄가중처벌등에관한법률위반(뇌물)·인정된죄명:뇌물수수])

원문: precedent-kr `형사/대법원/대법원_2011-05-26_2009도2453.md` (sha256 `b0cda99c35847afc…`).
문장 대장: `docs/agg3/ledger/2009도2453.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2009Do2453

namespace I1

/-!
## 쟁점 2009도2453-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "직무관련성이 있는 수뢰액을 특정하여 그에 따라 적용법조 및 추징액을 결정하였어야 함에도 불구하고"

**미증명** (court_undetermined): 대법원은 직무와 관련된 수뢰액을 특정하거나 구분이 불가능하면 추징하지 않았어야 한다며 심리 미진으로 파기환송했다. 수뢰액도 적용법조도 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 특정범죄 가중처벌 등에 관한 법률(2008. 12. 26. 법률 제9169호로 개정되기 전의 것) 제2조 제1항" -/
  f1 : w.law = .bribe
  /-- [s17] 원문: "형법 제129조 제1항 소정의 뇌물수수죄를 적용하고" -/
  f2 : w.base = some .bribery
  /-- [m1] 원문: "구 특정범죄 가중처벌 등에 관한 법률(2008. 12. 26. 법률 제9169호로 개정되기 전의 것) 제2조 제1항" -/
  f3 : w.citedOldBefore = some 20081226
  /-- [s4] 원문: "2009. 3. 6. 선고" -/
  f4 : w.lowerOn = some 20090306

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    citedOldBefore := some 20081226
    lowerOn := some 20090306 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2009Do2453
