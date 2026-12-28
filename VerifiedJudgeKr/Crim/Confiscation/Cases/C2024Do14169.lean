import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2025-04-24 선고 2024도14169 (정보통신망이용촉진및정보보호등에관한법률위반(일부인정된죄명및일부변경된죄명:게임산업진흥에관한법률위반)·업무방해)

원문: precedent-kr `형사/대법원/대법원_2025-04-24_2024도14169.md` (sha256 `16b47f813e54830a…`).
문장 대장: `docs/confisc48/ledger/2024도14169.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2024Do14169

namespace I1

/-!
## 쟁점 2024도14169-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s18] 원문: "피고인이 취득한 핵프로그램 판매대금도 업무방해죄에 의하여 취득한 재산으로서 구 범죄수익은닉규제법에 따른 추징 대상이라고 보아야 한다"

**미증명** (no_facts): 다툰 점은 판매대금이 업무방해죄에 의하여 생긴(취득한) 재산인지다. 이를 긍정하는 구절은 이 법원의 판단 문장(s18)뿐이고 그것도 구매한 이용자와 공동정범이 된다면이라는 조건이 붙어 있어, w.link = some .acquired를 받으면 순환이다. 판매대금을 몰수할 수 없는 때라는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "구 범죄수익은닉규제법이 정한 중대범죄" -/
  f1 : w.basis = .poca
  /-- [s15] 원문: "[별표] 제1호 카.항은 업무방해죄를 중대범죄로 규정하고 있으므로" -/
  f2 : w.predicate = some .listed
  /-- [s12] 원문: "이 부분 공소사실을 유죄로 판단하면서도" -/
  f3 : w.crimeFact = some .convicted
  /-- [s12] 원문: "피고인이 취득한 핵프로그램 판매대금" -/
  f4 : w.flow = some .toDefendant
  /-- [s12] 원문: "피고인이 취득한 핵프로그램 판매대금" -/
  f5 : w.side = some .taker

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca
    predicate := some .listed
    crimeFact := some .convicted
    flow := some .toDefendant
    side := some .taker }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2024Do14169
