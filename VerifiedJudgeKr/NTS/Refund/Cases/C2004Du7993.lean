import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2006-05-11 선고 2004두7993 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-05-11_2004두7993.md` (sha256 `e33d693f18f38930…`).
문장 대장: `docs/nts45/ledger/2004두7993.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2004Du7993

namespace I1

/-!
## 쟁점 2004두7993-1 — 보정용

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s17] 원문: "피고가 조리상의 경정청구권에 기초한 원고의 이 사건 경정청구를 받아들이지 아니하는 회신을 하였다고 하더라도 그 회신은 항고소송의 대상이 되는 거부처분에 해당한다고 할 수 없으므로"

**미증명** (no_facts): 원고는 원천징수세액을 자진 납부한 원천징수의무자이므로 규칙에서 청구권자가 되는 길은 제4항(WhFiler)뿐이다. 이를 부정하려면 귀속 과세연도가 2003년 전이라는 사실(taxYear, 제7008호 부칙: 2003. 12. 30.이 속하는 과세연도분부터) 또는 지급조서를 기한 내에 내지 않았다는 사실 등이 있어야 하는데, 판결문에는 귀속연도·지급조서 제출·경정청구일을 말하는 구절이 없다. 법원은 이 사건 청구가 '조리상의 경정청구권에 기초한' 것이라고만 했고(s17), 청구의 근거가 세법 규정이 아니라는 사실을 옮길 World 어휘가 없다. 납세의무자 본인으로서의 청구권자(Filer1, Filer2, CptFiler)가 아니라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "소득금액변동통지에 따라 자진 납부한 원천징수세액의 환급을 청구하는 원고의 이 사건 경정청구" -/
  f1 : w.claimant = .withholdingAgent
  /-- [s14] 원문: "소득금액변동통지에 따라 자진 납부한 원천징수세액" -/
  f2 : w.whPaid = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Filer1 w ∧ ¬ Filer2 w ∧ ¬ CptFiler w := by
  simp [Filer1, Filer2, CptFiler, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimant := .withholdingAgent
    whPaid := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2004Du7993
