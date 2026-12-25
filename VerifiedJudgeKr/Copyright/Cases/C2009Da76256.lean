import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2010-03-11 선고 2009다76256 (저작권침해로인한손해배상)

원문: precedent-kr `민사/대법원/대법원_2010-03-11_2009다76256.md` (sha256 `e3774a114d908424…`).
문장 대장: `docs/copyright/ledger/2009다76256.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2009Da76256

namespace I1

/-!
## 쟁점 2009다76256-1 — 보정용

법원의 결론: 결론 없음
[s13] 원문: "채증법칙을 위반하여 사실을 오인함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 직접 침해(서버 저장)를 단정하기에 부족하다며 파기환송하였다. 침해 여부의 결론은 환송심에 남았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "썸네일 이미지를 추출하여 별도로 피고가 직접 관리·운영하는 서버에 저장한 다음" -/
  f1 : w.storedThumbAndAddressOnly

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    storedThumbAndAddressOnly := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2009Da76256
