import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2006-12-22 선고 2004다63354 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2006-12-22_2004다63354.md` (sha256 `d3847a9e9decc6cb…`).
원심: 서울고등법원 2004-10-22 선고 2003나80743, precedent-kr `민사/하급심/서울고등법원_2004-10-22_2003나80743.md` (sha256 `77f204f3e1ee58ae…`).
문장 대장: `docs/tort766/ledger/2004다63354.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2004Da63354

namespace I1

/-!
## 쟁점 2004다63354-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s19] 원문: "원심이 민법 제766조 제1항의 단기소멸시효가 적용되어야 한다는 피고들의 항변을 배척한 조치는 위와 같은 법리에 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: not_tort_basis
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2004-10-22 선고 2003나80743 · a75] 원문: "상법 제401조 제1항이 정한 바에 따라"
  상급심이 수긍함: [s19] "원심이 민법 제766조 제1항의 단기소멸시효가 적용되어야 한다는 피고들의 항변을 배척한 조치는 위와 같은 법리에 따른 것으로서 정당하고" -/
  f1 : w.basis = .directorThirdParty

theorem holding (w : World) (hf : Findings w) : ¬ ShortLapsed w := by
  exact not_short_of_basis w (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .directorThirdParty }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2004Da63354
