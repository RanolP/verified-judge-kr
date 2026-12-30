import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2005-03-25 선고 2004두14106 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2005-03-25_2004두14106.md` (sha256 `c1f30bc5887e3307…`).
문장 대장: `docs/med66/ledger/2004두14106.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2004Du14106

namespace I1

/-!
## 쟁점 2004두14106-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 없다
[s12] 원문: "'원고가 치과의사가 아닌 치과위생사로 하여금 의료행위를 하게 한 사실'이 인정되지 아니한다"

**미증명** (vocab_gap): 순환: 원고가 치과위생사에게 구강검진을 하게 했는지(ordered)가 바로 다툰 점이다. 판결문은 "하게 하였다거나 … 알고 있었다는 점을 인정하기에는 부족하다"는 증거 판단만 말하고, 그 밑의 사정(치과의사를 지시·감독하거나 구강검진을 관장할 권한이 있었다고 볼 자료가 없음)도 시키지 않았다는 사실의 인정이 아니어서 ordered = some false로 옮길 수 없다. 증명 부족을 나타내는 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 처분의 사유인 '원고가 치과의사가 아닌 치과위생사로 하여금 의료행위를 하게 한 사실'" -/
  f1 : w.ground = some .delegate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .delegate }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004두14106-2 — 보정용

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s10] 원문: "이 사건 처분의 취소를 구할 이익이 있다고 보아야 할 것이라는 이유로 본안전 항변을 배척한 것은 옳고"

**미증명** (rule_gap): 소의 이익(제재 전력이 면허취소의 가중요건이 되는 경우)은 규칙에 없다. 정지기간(2003. 9. 1.부터 2003. 9. 30.까지)이 지났다는 사실을 담을 필드도 없다.
-/

end I2

end VJK.Admin.MedicalLicense.Cases.C2004Du14106
