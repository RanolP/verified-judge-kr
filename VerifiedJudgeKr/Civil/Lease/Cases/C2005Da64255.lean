import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2007-11-29 선고 2005다64255 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2007-11-29_2005다64255.md` (sha256 `8deff287c3846cc6…`).
문장 대장: `docs/lease3/ledger/2005다64255.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2005Da64255

namespace I1

/-!
## 쟁점 2005다64255-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "심리·판단하지 아니한 채, 원고가 이 사건 전대 당시 임대인 송림주택건설로부터 동의를 받지 않았다는 이유만으로 만연히 원고의 이 사건 배당이의 청구를 기각하고 말았는바"

**미증명** (court_undetermined): 대법원은 원고의 전대가 배신적 행위가 아닌 특별한 사정이 있는 경우에 '해당한다고 볼 소지가 충분히 있'다고만 하고, 그 여부와 대항요건의 유지 존속을 심리·판단하지 않았다는 이유로 원심을 파기환송했다. 원고가 소액임차인으로서 우선변제를 받을 수 있는지는 결론내지 않았다. 전차인의 점유·주민등록을 통한 대항요건 유지(간접점유)도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고와 송림주택건설 사이의 임대차계약에도" -/
  f1 : w.leased = true
  /-- [s13] 원문: "이 사건 아파트는 임대주택법에 의하여 건설된 20평형대의 임대주택으로서" -/
  f2 : w.premises = .dwelling
  /-- [s13] 원문: "원고는 2000. 3. 29. 자신이 보관하던 송림주택건설과의 임대차계약서상에 확정일자를 받은 다음" -/
  f3 : w.fixedDate = some 20000329

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fixedDate := some 20000329 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2005Da64255
