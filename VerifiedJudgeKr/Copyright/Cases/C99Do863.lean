import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2002-01-25 선고 99도863 (컴퓨터프로그램보호법위반(인정된죄명:저작권법위반))

원문: precedent-kr `형사/대법원/대법원_2002-01-25_99도863.md` (sha256 `285f4f20152f4ec2…`).
문장 대장: `docs/copyright/ledger/99도863.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C99Do863

namespace I1

/-!
## 쟁점 99도863-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s9] 원문: "2차적 저작물에 관한 법리오해 및 채증법칙 위반 등의 위법이 있다고 할 수 없다"

**미증명** (no_facts): 편곡에 부가된 수정·증감의 구체 내용이 없다. s8의 "차별성과 독창성이 인정" "고도의 창작적 노력"은 2차적저작물성 판단 자체다. 빠진 사실: 원곡과 달라진 선율·화성·편성.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고인은 피해자가 편곡한 위 184곡을 임의로 복제하여" -/
  f1 : w.copiedAndDistributed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiedAndDistributed := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C99Do863
