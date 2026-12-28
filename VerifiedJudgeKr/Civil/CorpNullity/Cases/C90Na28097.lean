import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울고등법원 1991-07-25 선고 90나28097 (주주총회결의부존재확인등)

원문: precedent-kr `민사/하급심/서울고등법원_1991-07-25_90나28097.md` (sha256 `1ecebf05f82f4aff…`).
문장 대장: `docs/corpnull429/ledger/90나28097.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C90Na28097

namespace I1

/-!
## 쟁점 90나28097-1 — hold-out(사후 검증)

법원의 결론: 제소기간을 지켰다
[s18] 원문: "소의 제기기간에 구애받지 아니하고 누구라도 언제든지 제소할 수 있다 할 것이므로 피고의 셋째 항변 역시 이유없어"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "신주 24,000주를 발행하기로 결의한" -/
  f1 : w.act = some .shares
  /-- [s35] 원문: "신주발행의 부존재확인을 소구할" -/
  f2 : w.form = some .nonexistence

theorem holding (w : World) (hf : Findings w) : Timely w := by
  exact Or.inr ⟨hf.f2, Or.inl hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    form := some .nonexistence }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90나28097-2 — hold-out(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s29] 원문: "원고들은 여전히 별지목록 기재 각 원고별 주권으로 표상된 각 주식의 적법한 양수인이라 할 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "각 양도한다는 취지의 주식양도양수증서 6통을" -/
  f1 : w.transferMade = some true
  /-- [s23] 원문: "대경식품 소유주식 14,000주에 대한 별지목록 기재주권을 원고들에게 교부한사실" -/
  f2 : w.certIssued = some true
  /-- [s23] 원문: "대경식품 소유주식 14,000주에 대한 별지목록 기재주권을 원고들에게 교부한사실" -/
  f3 : w.delivered = some true

theorem holding (w : World) (hf : Findings w) : HoldsShares w := by
  exact ⟨hf.f1, Or.inr ⟨hf.f2, hf.f3⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferMade := some true
    certIssued := some true
    delivered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 90나28097-3 — hold-out(사후 검증)

법원의 결론: 회사에 대하여 주주권을 행사할 수 있다
[s30] 원문: "원고들은 피고 회사의 실질상의 주주로서 피고 회사에 대한 주주로서의 권리가 존재한다 할것이고"

**미증명** (no_facts): 순환: 피고는 원고들이 적법한 양수인이 아니라며 명의개서를 거절했고, 그 거절이 정당한 이유 없는 것인지(refusalUnjust)가 바로 다툰 점이다. 그 평가를 전제로 받지 않으면 주주명부에 없는 양수인이 주주권을 행사할 수 있다는 결론이 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "1991.1.28.자로 다시 피고 회사에 대하여 명의개서를 요구하였으나" -/
  f1 : w.refused = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    refused := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.CorpNullity.Cases.C90Na28097
