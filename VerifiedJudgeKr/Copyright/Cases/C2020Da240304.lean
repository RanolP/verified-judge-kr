import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2022-05-12 선고 2020다240304 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2022-05-12_2020다240304.md` (sha256 `b6a49acc9441aa85…`).
문장 대장: `docs/copyright/ledger/2020다240304.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2020Da240304

namespace I1

/-!
## 쟁점 2020다240304-1 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s14] 원문: "저작재산권의 침해에 관한 법리오해 등으로 판결에 영향을 미친 잘못이 없다"

**미증명** (no_facts): 이용권 유보 법리(s9)의 요건 가운데 설계비 상당 부분의 지급, 공사 중단 시의 중대한 사회적·경제적 손실, 완성 부분이 건축주에게 이익이라는 점이 이 판결문에 없다. s12의 "유보되어 있다"는 결론 자체다. 빠진 사실: 설계비 상당 부분의 지급, 공사 중단 시의 중대한 사회적·경제적 손실, 완성 부분이 건축주에게 이익이라는 사정.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 설계도서를 작성·제공하여 이에 대한 이용을 허락하였다" -/
  f1 : w.designsDelivered
  /-- [s12] 원문: "약 95%의 건축공사가 진행된" -/
  f2 : w.constructionAdvanced

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    designsDelivered := True
    constructionAdvanced := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020다240304-2 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s16] 원문: "저작인격권 침해를 부정한 원심의 결론은 정당하고"

**미증명** (no_facts): 어떤 저작인격권이 문제였는지와 부정한 이유가 판결문에 없다. 빠진 사실: 침해되었다는 권리의 종류와 피고들의 행위.
-/

end I2

end VJK.Copyright.Ledger.Cases.C2020Da240304
