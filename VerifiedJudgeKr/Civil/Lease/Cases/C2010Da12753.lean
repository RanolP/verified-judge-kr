import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2010-05-13 선고 2010다12753 (건물명도등)

원문: precedent-kr `민사/대법원/대법원_2010-05-13_2010다12753.md` (sha256 `78a3767f7d55919a…`).
문장 대장: `docs/lease3/ledger/2010다12753.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2010Da12753

namespace I1

/-!
## 쟁점 2010다12753-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s12] 원문: "임차인인 피고가 그 증액분에 기한 임차권으로 경락인인 원고에게 대항할 수 없다고 판단한 것은 정당하고"

**미증명** (rule_gap): 법원은 대항력을 갖춘 임차인이 압류등기 뒤에 증액한 보증금 부분으로는 경락인에게 대항할 수 없다고 했다. 규칙은 보증금 증액분의 대항을 담고 있지 않고(rules_notes '규칙에 없는 것'), World에 증액 시기를 적을 필드가 없다. 판결문에는 인도일·주민등록일·압류등기일·증액일의 날짜도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "임차인인 피고" -/
  f1 : w.leased = true
  /-- [s12] 원문: "경락인인 원고" -/
  f2 : w.rival = .auctionBuyer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2010Da12753
