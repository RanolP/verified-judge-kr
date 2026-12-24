import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2003-10-23 선고 2002도446 (상표법위반(공소취소)·부정경쟁방지및영업비밀보호에관한법률위반(공소취소)·저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2003-10-23_2002도446.md` (sha256 `530c0eadb9c123b5…`).
문장 대장: `docs/copyright/ledger/2002도446.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2002Do446

namespace I1

/-!
## 쟁점 2002도446-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s11] 원문: "원심의 위와 같은 판단은 수긍이 가고"

**미증명** (no_facts): 다툼은 달마시안 캐릭터의 창작성(저작물성)과 실질적 유사성이다. 판결문에는 "창작성의 요건을 갖추었다", "실질적으로 유사한"이라는 결론 판단만 있고, 먼저 있던 것과의 관계를 말하는 원자 사실이 없다. 빠진 사실: 먼저 있던 그림·캐릭터와 무엇이 같고 다른지, 피고인 그림의 어느 표현이 같은지.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원단 등에 복제하여 판매 등을 한" -/
  f1 : w.copiedAndDistributed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiedAndDistributed := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002도446-2 — 보정용

법원의 결론: 고소 있음(공소제기 유효)
[s18] 원문: "저작재산권을 침해하였다는 취지가 포함되어 있었다고 봄이 상당하다"

**미증명** (rule_gap): 다툼은 고소보충진술서의 "버니 캐릭터"가 뱁스 버니·버스터 버니를 포함하는지다. 판결문의 일반 법리([s17])는 "의사를 확정할 수 있으면 된다"까지이고, 총칭 기재가 개별 저작물을 포함한다고 도출하는 법리는 없다. 고소장 기재 내용은 [s18]에 있으나 이를 담는 어휘를 만들지 않았다.
-/

end I2

end VJK.Copyright.Ledger.Cases.C2002Do446
