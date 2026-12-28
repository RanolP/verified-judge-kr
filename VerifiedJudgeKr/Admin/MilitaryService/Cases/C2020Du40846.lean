import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2021-05-07 선고 2020두40846 (전문연구요원복무만료처분등취소)

원문: precedent-kr `일반행정/대법원/대법원_2021-05-07_2020두40846.md` (sha256 `964bc059df285de1…`).
문장 대장: `docs/mil88/ledger/2020두40846.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2020Du40846

namespace I1

/-!
## 쟁점 2020두40846-1 — 보정용

법원의 결론: 처분의 사유나 면제 연령에 관한 행정청의 판단이 맞다
[s18] 원문: "원심의 이러한 판단에 구 병역법 제41조 제1항 제1호에서 정한 ‘부정한 방법’의 해석ㆍ적용에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: actual_manager
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "자신의 아버지 소외 1이 주식회사 아이네캅의 실질적 경영자라는 사실" -/
  f1 : w.kinOfActualManager = some true
  /-- [s17] 원문: "알면서도 전직 과정에서 피고에게 제출한 확인서에 주식회사 아이네캅의 대표이사를 소외 2로 기재한 것" -/
  f2 : w.falsePaper = some true
  /-- [s17] 원문: "구 병역법 제41조 제1항 제1호의 ‘거짓 진술’로서 ‘부정한 방법’" -/
  f3 : w.basis = some .fraud

theorem holding (w : World) (hf : Findings w) : BasisMet w := by
  simp [BasisMet, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kinOfActualManager := some true
    falsePaper := some true
    basis := some .fraud }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2020Du40846
