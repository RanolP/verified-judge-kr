import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2020-02-27 선고 2016두60898 (양도소득세등무효확인의소)

원문: precedent-kr `세무/대법원/대법원_2020-02-27_2016두60898.md` (sha256 `61d5f44c57eefc7c…`).
문장 대장: `docs/adm19/ledger/2016두60898.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2016Du60898

namespace I1

/-!
## 쟁점 2016두60898-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s28] 원문: "이 사건 결정이 외부적으로 성립하였음을 인정할 수 있는 다른 사정이 없는 한 항고소송의 대상이 되는 처분이 존재한다고 보기 어렵다"

**미증명** (court_undetermined): 대법원은 답변서·준비서면과 가산세감면 거부 통지가 결정의 통지가 아니라고만 하고, 외부적 성립을 인정할 다른 사정이 있는지를 심리하라며 파기환송했다(s28-s29, s31). 옛 값 unlawful은 조건부 문장을 결론으로 읽은 것이다. 참고: 옮긴 두 전제만으로도 Barred.unnotified가 성립하므로 다른 통지 사정이 없다는 점이 확정돼야 결론이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "이 사건 기한 후 신고 내용대로 양도소득세 과세표준 및 세액에 대한 결정" -/
  f1 : w.act = some (.determination .first)
  /-- [s21] 원문: "이를 원고에게 별도로 통지하지는 않았다" -/
  f2 : w.first.noticed = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .first)
    first := { noticed := some false } }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C2016Du60898
