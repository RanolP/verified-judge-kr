import VerifiedJudgeKr

/-!
`scripts/ledger/strength.py`가 부르는 추출기. `holding` 증명 항이 **실제로 쓰는** 전제와 규칙을 뽑는다.

- 전제: 증명 항에 나타나는 `Findings.f*`, `Assessments.a*`. `have _ := hf.f1`처럼 적기만 하고 쓰지 않은 것은
  항을 줄인 뒤에 세므로 빠진다.
- 규칙: 증명 항과 목표에서 시작해 이 저장소의 정의·보조정리를 끝까지 따라가 닿는 상수. 정의 안의 갈래 가운데
  어느 것을 썼는지는 가리지 않으므로 넓게 잡힌다.

출력 파일은 환경 변수 `VJK_STRENGTH_OUT`이다. 줄: `P <theorem> <전제,…> <규칙 상수,…>` / `D <상수> <주석>`.
-/

open Lean Elab Command

/-- 쓰지 않는 `have`·`let`과 바로 적용되는 `fun`을 줄인다. -/
partial def vjkStrip (e : Expr) : Expr :=
  e.replace fun e =>
    if e.isHeadBetaTarget then some (vjkStrip e.headBeta) else
    match e with
    | .app (.app (.app (.app (.const ``letFun _) _) _) v) (.lam _ _ b _) => some (vjkStrip (b.instantiate1 v))
    | .letE _ _ v b _ => some (vjkStrip (b.instantiate1 v))
    | _ => none

def vjkDirect (ci : ConstantInfo) : Array Name :=
  ci.type.getUsedConstants ++ match ci with
    | .thmInfo v => (vjkStrip v.value).getUsedConstants
    | .defnInfo v => (vjkStrip v.value).getUsedConstants
    | .inductInfo v => v.ctors.toArray
    | _ => #[]

/-- `c`를 이 저장소의 이름으로 바꾼다. `X.eq_1`, `X.match_1` 같은 것은 `X`로 본다. -/
def vjkName (c : Name) : Option Name :=
  if !(`VJK).isPrefixOf c then none else
  match c with
  | .str p s => if s.startsWith "eq_" || s.startsWith "match_" then some p else some c
  | _ => some c

partial def vjkClose (env : Environment) (n : Name) (follow : ConstantInfo → Name → Bool)
    (seen : NameSet) : NameSet := Id.run do
  let some ci := env.find? n | return seen
  let mut seen := seen
  for c in vjkDirect ci do
    let some c := vjkName c | continue
    if seen.contains c then continue
    seen := seen.insert c
    match env.find? c with
    | some ci' => if follow ci' c then seen := vjkClose env c follow seen
    | none => pure ()
  return seen

run_cmd do
  let some out ← IO.getEnv "VJK_STRENGTH_OUT" | throwError "VJK_STRENGTH_OUT이 없다"
  let env ← getEnv
  let mut lines := #[]
  let mut rules : NameSet := {}
  for (n, _) in env.constants.map₁.toList do
    let .str ns "holding" := n | continue
    unless (`VJK).isPrefixOf n do continue
    -- 전제: 보조정리와 이 쟁점 안의 정의만 따라간다(규칙 정의는 전제를 부르지 않는다).
    let near := vjkClose env n (fun ci c => ci matches .thmInfo _ || ns.isPrefixOf c) {}
    let prem := near.toList.filterMap fun c => match c with
      | .str (.str p k) f => if p == ns && (k == "Findings" || k == "Assessments") && f != "mk" then some f else none
      | _ => none
    let far := vjkClose env n (fun _ c => !ns.isPrefixOf c || c != ns ++ `Findings) {}
    let far := far.toList.filter fun c => !ns.isPrefixOf c
    for c in far do rules := rules.insert c
    lines := lines.push s!"P\t{n}\t{",".intercalate prem}\t{",".intercalate (far.map toString)}"
  for c in rules.toList do
    if let some d ← findDocString? env c then
      lines := lines.push s!"D\t{c}\t{(d.replace "\n" " ").replace "\t" " "}"
  IO.FS.writeFile out ("\n".intercalate lines.toList ++ "\n")
