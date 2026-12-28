import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2002-09-10 선고 2002두1786 (징병검사수검명령처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2002-09-10_2002두1786.md` (sha256 `61a053a611c8eb06…`).
문장 대장: `docs/mil88/ledger/2002두1786.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2002Du1786

namespace I1

/-!
## 쟁점 2002두1786-1 — 보정용

법원의 결론: 처분의 사유나 면제 연령에 관한 행정청의 판단이 맞다
[s10] 원문: "그 면제연령이 36세로 연장되었다고 한 원심의 판단은 앞서 본 법리에 따른 것이어서 정당하고"

이 판결이 스스로 세운 법리로 증명함: postponed_history
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1969. 4. 11.에 출생하고" -/
  f1 : w.birthOn = some 19690411
  /-- [s10] 원문: "국외 체재 또는 거주의 사유로 현역병입영 의무가 연기되었던" -/
  f2 : w.extKind = some .abroadPostponed
  /-- [s10] 원문: "1989년부터 1996년까지 사이에" -/
  f3 : w.extensionOn = some 19890101

theorem holding (w : World) (hf : Findings w) : exemptAge w = some 36 := by
  simp [exemptAge, extended, hf.f1, hf.f2, hf.f3, exemptAges, Date.year]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    birthOn := some 19690411
    extKind := some .abroadPostponed
    extensionOn := some 19890101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2002Du1786
