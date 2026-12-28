import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 1986-10-11 선고 86노2530 (특정경제범죄가중처벌등에관한법률위반등피고사건)

원문: precedent-kr `형사/하급심/서울고등법원_1986-10-11_86노2530.md` (sha256 `69d207de77158142…`).
문장 대장: `docs/agg3/ledger/86노2530.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C86No2530

namespace I1

/-!
## 쟁점 86노2530-1 — hold-out(사후 검증)

법원의 결론: 액수나 죄수에 관한 그 밖의 판단만 했다
[s63] 원문: "형사소송법 제326조 제1호에 의하여 면소를 선고하기로 한다"

**미증명** (other): 기판력을 이유로 면소했을 뿐 이 사건 범행이 가중처벌 조항에 해당하는지는 결론 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "특정경제범죄가중처벌등에 관한 법률 제3조 제1항 제3호" -/
  f1 : w.law = .property

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C86No2530
