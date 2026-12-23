import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2010-05-27 선고 2010다10276 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2010-05-27_2010다10276.md` (sha256 `a5a20a5310c4a50c…`).
문장 대장: `docs/lease3/ledger/2010다10276.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2010Da10276

namespace I1

/-!
## 쟁점 2010다10276-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s12] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (rule_gap): 법원은 임차권과 분리된 임차보증금반환채권만 양수한 사람은 제3조의2 제2항의 '임차인'이 아니어서 우선변제권을 행사할 수 없다고 했다. 규칙은 임차권·보증금반환채권의 양도를 다루지 않고(Rules.lean '다루지 않는 것'), World에 권리를 주장하는 사람이 임차인 본인인지 채권양수인인지를 적을 자리가 없다. 임차인 소외인이 저당권 취득 전에 확정일자 있는 대항요건을 갖췄다는 부분은 원고 주장을 소개한 구절이어서 전제로 삼지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고는 임차인 소외인으로부터 임대차보증금반환채권을 양수한 일반 금전채권자에 불과할 뿐" -/
  f1 : w.leased = true
  /-- [s12] 원문: "서울 양천구 (동 및 지번 생략) ○○마을 3단지아파트 301동 102호(이하 ‘이 사건 부동산’라고 한다)" -/
  f2 : w.premises = .dwelling
  /-- [s12] 원문: "서울 양천구 (동 및 지번 생략) ○○마을 3단지아파트 301동 102호(이하 ‘이 사건 부동산’라고 한다)" -/
  f3 : w.site = some .seoul

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    site := some .seoul }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2010Da10276
