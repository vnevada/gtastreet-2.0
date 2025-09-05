import {
  S as X,
  i as Y,
  s as Z,
  P as B,
  c as g,
  m as _,
  t as d,
  a as h,
  d as b,
  b as M,
  o as y,
  e as ee,
  g as A,
  h as v,
  j as P,
  k as w,
  l as x,
  n as p,
  p as T,
  A as j,
  B as H,
  q as I,
} from "./index-754e53ce.js";
import { P as O } from "./PopoverButton-a666ba12.js";
function te(a) {
  let e, l, t;
  return (
    (l = new A({
      props: { title: "Texture", min: 0, max: 10, step: 1, value: a[11] },
    })),
    {
      c() {
        (e = v("form")), g(l.$$.fragment), w(e, "class", "grid gap-8");
      },
      m(s, r) {
        x(s, e, r), _(l, e, null), (t = !0);
      },
      p: I,
      i(s) {
        t || (d(l.$$.fragment, s), (t = !0));
      },
      o(s) {
        h(l.$$.fragment, s), (t = !1);
      },
      d(s) {
        s && T(e), b(l);
      },
    }
  );
}
function le(a) {
  let e, l;
  return (
    (e = new B({
      props: {
        title: "Thiết lập phụ",
        $$slots: { default: [te] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, s) {
        _(e, t, s), (l = !0);
      },
      p(t, s) {
        const r = {};
        s & 268435456 && (r.$$scope = { dirty: s, ctx: t }), e.$set(r);
      },
      i(t) {
        l || (d(e.$$.fragment, t), (l = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (l = !1);
      },
      d(t) {
        b(e, t);
      },
    }
  );
}
function se(a) {
  let e, l;
  return (
    (e = new O({ props: { $$slots: { default: [le] }, $$scope: { ctx: a } } })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, s) {
        _(e, t, s), (l = !0);
      },
      p(t, s) {
        const r = {};
        s & 268435456 && (r.$$scope = { dirty: s, ctx: t }), e.$set(r);
      },
      i(t) {
        l || (d(e.$$.fragment, t), (l = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (l = !1);
      },
      d(t) {
        b(e, t);
      },
    }
  );
}
function ae(a) {
  let e,
    l,
    t = a[1][0] + "",
    s,
    r,
    f,
    $ = a[27] + "",
    m;
  return {
    c() {
      (e = v("div")),
        (l = v("small")),
        (s = j(t)),
        (r = P()),
        (f = v("small")),
        (m = j($)),
        w(l, "class", "text-primary-500"),
        w(
          e,
          "class",
          "flex justify-between px-8 text-primary-300 leading-none"
        ),
        w(e, "slot", "label");
    },
    m(o, u) {
      x(o, e, u), p(e, l), p(l, s), p(e, r), p(e, f), p(f, m);
    },
    p(o, u) {
      u & 2 && t !== (t = o[1][0] + "") && H(s, t),
        u & 134217728 && $ !== ($ = o[27] + "") && H(m, $);
    },
    d(o) {
      o && T(e);
    },
  };
}
function re(a) {
  let e, l, t;
  return (
    (l = new A({
      props: { title: "Texture", min: 0, max: 10, step: 1, value: a[13] },
    })),
    {
      c() {
        (e = v("form")), g(l.$$.fragment), w(e, "class", "grid gap-8");
      },
      m(s, r) {
        x(s, e, r), _(l, e, null), (t = !0);
      },
      p: I,
      i(s) {
        t || (d(l.$$.fragment, s), (t = !0));
      },
      o(s) {
        h(l.$$.fragment, s), (t = !1);
      },
      d(s) {
        s && T(e), b(l);
      },
    }
  );
}
function ne(a) {
  let e, l;
  return (
    (e = new B({
      props: {
        title: "Thiết lập phụ",
        $$slots: { default: [re] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, s) {
        _(e, t, s), (l = !0);
      },
      p(t, s) {
        const r = {};
        s & 268435456 && (r.$$scope = { dirty: s, ctx: t }), e.$set(r);
      },
      i(t) {
        l || (d(e.$$.fragment, t), (l = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (l = !1);
      },
      d(t) {
        b(e, t);
      },
    }
  );
}
function oe(a) {
  let e, l;
  return (
    (e = new O({ props: { $$slots: { default: [ne] }, $$scope: { ctx: a } } })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, s) {
        _(e, t, s), (l = !0);
      },
      p(t, s) {
        const r = {};
        s & 268435456 && (r.$$scope = { dirty: s, ctx: t }), e.$set(r);
      },
      i(t) {
        l || (d(e.$$.fragment, t), (l = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (l = !1);
      },
      d(t) {
        b(e, t);
      },
    }
  );
}
function ue(a) {
  let e,
    l,
    t = a[3][0] + "",
    s,
    r,
    f,
    $ = a[27] + "",
    m;
  return {
    c() {
      (e = v("div")),
        (l = v("small")),
        (s = j(t)),
        (r = P()),
        (f = v("small")),
        (m = j($)),
        w(l, "class", "text-primary-500"),
        w(
          e,
          "class",
          "flex justify-between px-8 text-primary-300 leading-none"
        ),
        w(e, "slot", "label");
    },
    m(o, u) {
      x(o, e, u), p(e, l), p(l, s), p(e, r), p(e, f), p(f, m);
    },
    p(o, u) {
      u & 8 && t !== (t = o[3][0] + "") && H(s, t),
        u & 134217728 && $ !== ($ = o[27] + "") && H(m, $);
    },
    d(o) {
      o && T(e);
    },
  };
}
function fe(a) {
  let e, l, t;
  return (
    (l = new A({
      props: { title: "Texture", min: 0, max: 10, step: 1, value: a[15] },
    })),
    {
      c() {
        (e = v("form")), g(l.$$.fragment), w(e, "class", "grid gap-8");
      },
      m(s, r) {
        x(s, e, r), _(l, e, null), (t = !0);
      },
      p: I,
      i(s) {
        t || (d(l.$$.fragment, s), (t = !0));
      },
      o(s) {
        h(l.$$.fragment, s), (t = !1);
      },
      d(s) {
        s && T(e), b(l);
      },
    }
  );
}
function $e(a) {
  let e, l;
  return (
    (e = new B({
      props: {
        title: "Thiết lập phụ",
        $$slots: { default: [fe] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, s) {
        _(e, t, s), (l = !0);
      },
      p(t, s) {
        const r = {};
        s & 268435456 && (r.$$scope = { dirty: s, ctx: t }), e.$set(r);
      },
      i(t) {
        l || (d(e.$$.fragment, t), (l = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (l = !1);
      },
      d(t) {
        b(e, t);
      },
    }
  );
}
function me(a) {
  let e, l;
  return (
    (e = new O({ props: { $$slots: { default: [$e] }, $$scope: { ctx: a } } })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, s) {
        _(e, t, s), (l = !0);
      },
      p(t, s) {
        const r = {};
        s & 268435456 && (r.$$scope = { dirty: s, ctx: t }), e.$set(r);
      },
      i(t) {
        l || (d(e.$$.fragment, t), (l = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (l = !1);
      },
      d(t) {
        b(e, t);
      },
    }
  );
}
function pe(a) {
  let e,
    l,
    t = a[5][0] + "",
    s,
    r,
    f,
    $ = a[27] + "",
    m;
  return {
    c() {
      (e = v("div")),
        (l = v("small")),
        (s = j(t)),
        (r = P()),
        (f = v("small")),
        (m = j($)),
        w(l, "class", "text-primary-500"),
        w(
          e,
          "class",
          "flex justify-between px-8 text-primary-300 leading-none"
        ),
        w(e, "slot", "label");
    },
    m(o, u) {
      x(o, e, u), p(e, l), p(l, s), p(e, r), p(e, f), p(f, m);
    },
    p(o, u) {
      u & 32 && t !== (t = o[5][0] + "") && H(s, t),
        u & 134217728 && $ !== ($ = o[27] + "") && H(m, $);
    },
    d(o) {
      o && T(e);
    },
  };
}
function ce(a) {
  let e, l, t;
  return (
    (l = new A({
      props: { title: "Texture", min: 0, max: 10, step: 1, value: a[17] },
    })),
    {
      c() {
        (e = v("form")), g(l.$$.fragment), w(e, "class", "grid gap-8");
      },
      m(s, r) {
        x(s, e, r), _(l, e, null), (t = !0);
      },
      p: I,
      i(s) {
        t || (d(l.$$.fragment, s), (t = !0));
      },
      o(s) {
        h(l.$$.fragment, s), (t = !1);
      },
      d(s) {
        s && T(e), b(l);
      },
    }
  );
}
function ie(a) {
  let e, l;
  return (
    (e = new B({
      props: {
        title: "Thiết lập phụ",
        $$slots: { default: [ce] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, s) {
        _(e, t, s), (l = !0);
      },
      p(t, s) {
        const r = {};
        s & 268435456 && (r.$$scope = { dirty: s, ctx: t }), e.$set(r);
      },
      i(t) {
        l || (d(e.$$.fragment, t), (l = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (l = !1);
      },
      d(t) {
        b(e, t);
      },
    }
  );
}
function ge(a) {
  let e, l;
  return (
    (e = new O({ props: { $$slots: { default: [ie] }, $$scope: { ctx: a } } })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, s) {
        _(e, t, s), (l = !0);
      },
      p(t, s) {
        const r = {};
        s & 268435456 && (r.$$scope = { dirty: s, ctx: t }), e.$set(r);
      },
      i(t) {
        l || (d(e.$$.fragment, t), (l = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (l = !1);
      },
      d(t) {
        b(e, t);
      },
    }
  );
}
function _e(a) {
  let e,
    l,
    t = a[7][0] + "",
    s,
    r,
    f,
    $ = a[27] + "",
    m;
  return {
    c() {
      (e = v("div")),
        (l = v("small")),
        (s = j(t)),
        (r = P()),
        (f = v("small")),
        (m = j($)),
        w(l, "class", "text-primary-500"),
        w(
          e,
          "class",
          "flex justify-between px-8 text-primary-300 leading-none"
        ),
        w(e, "slot", "label");
    },
    m(o, u) {
      x(o, e, u), p(e, l), p(l, s), p(e, r), p(e, f), p(f, m);
    },
    p(o, u) {
      u & 128 && t !== (t = o[7][0] + "") && H(s, t),
        u & 134217728 && $ !== ($ = o[27] + "") && H(m, $);
    },
    d(o) {
      o && T(e);
    },
  };
}
function de(a) {
  let e, l, t;
  return (
    (l = new A({
      props: { title: "Texture", min: 0, max: 10, step: 1, value: a[19] },
    })),
    {
      c() {
        (e = v("form")), g(l.$$.fragment), w(e, "class", "grid gap-8");
      },
      m(s, r) {
        x(s, e, r), _(l, e, null), (t = !0);
      },
      p: I,
      i(s) {
        t || (d(l.$$.fragment, s), (t = !0));
      },
      o(s) {
        h(l.$$.fragment, s), (t = !1);
      },
      d(s) {
        s && T(e), b(l);
      },
    }
  );
}
function he(a) {
  let e, l;
  return (
    (e = new B({
      props: {
        title: "Thiết lập phụ",
        $$slots: { default: [de] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, s) {
        _(e, t, s), (l = !0);
      },
      p(t, s) {
        const r = {};
        s & 268435456 && (r.$$scope = { dirty: s, ctx: t }), e.$set(r);
      },
      i(t) {
        l || (d(e.$$.fragment, t), (l = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (l = !1);
      },
      d(t) {
        b(e, t);
      },
    }
  );
}
function be(a) {
  let e, l;
  return (
    (e = new O({ props: { $$slots: { default: [he] }, $$scope: { ctx: a } } })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, s) {
        _(e, t, s), (l = !0);
      },
      p(t, s) {
        const r = {};
        s & 268435456 && (r.$$scope = { dirty: s, ctx: t }), e.$set(r);
      },
      i(t) {
        l || (d(e.$$.fragment, t), (l = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (l = !1);
      },
      d(t) {
        b(e, t);
      },
    }
  );
}
function ve(a) {
  let e,
    l,
    t = a[9][0] + "",
    s,
    r,
    f,
    $ = a[27] + "",
    m;
  return {
    c() {
      (e = v("div")),
        (l = v("small")),
        (s = j(t)),
        (r = P()),
        (f = v("small")),
        (m = j($)),
        w(l, "class", "text-primary-500"),
        w(
          e,
          "class",
          "flex justify-between px-8 text-primary-300 leading-none"
        ),
        w(e, "slot", "label");
    },
    m(o, u) {
      x(o, e, u), p(e, l), p(l, s), p(e, r), p(e, f), p(f, m);
    },
    p(o, u) {
      u & 512 && t !== (t = o[9][0] + "") && H(s, t),
        u & 134217728 && $ !== ($ = o[27] + "") && H(m, $);
    },
    d(o) {
      o && T(e);
    },
  };
}
function we(a) {
  let e, l, t, s, r, f, $, m, o, u, k;
  return (
    (l = new A({
      props: {
        title: "Mũ & mũ bảo hiểm",
        min: 0,
        max: a[0],
        step: 1,
        class: "relative",
        value: a[10],
        $$slots: {
          label: [
            ae,
            ({ max: n }) => ({ 27: n }),
            ({ max: n }) => (n ? 134217728 : 0),
          ],
          default: [se],
        },
        $$scope: { ctx: a },
      },
    })),
    (s = new A({
      props: {
        title: "Mắt kính",
        min: 0,
        max: a[2],
        step: 1,
        class: "relative",
        value: a[12],
        $$slots: {
          label: [
            ue,
            ({ max: n }) => ({ 27: n }),
            ({ max: n }) => (n ? 134217728 : 0),
          ],
          default: [oe],
        },
        $$scope: { ctx: a },
      },
    })),
    (f = new A({
      props: {
        title: "Tai nghe",
        min: 0,
        max: a[4],
        step: 1,
        class: "relative",
        value: a[14],
        $$slots: {
          label: [
            pe,
            ({ max: n }) => ({ 27: n }),
            ({ max: n }) => (n ? 134217728 : 0),
          ],
          default: [me],
        },
        $$scope: { ctx: a },
      },
    })),
    (m = new A({
      props: {
        title: "Đồng hồ",
        min: 0,
        max: a[6],
        step: 1,
        class: "relative",
        value: a[16],
        $$slots: {
          label: [
            _e,
            ({ max: n }) => ({ 27: n }),
            ({ max: n }) => (n ? 134217728 : 0),
          ],
          default: [ge],
        },
        $$scope: { ctx: a },
      },
    })),
    (u = new A({
      props: {
        title: "Vòng tay",
        min: 0,
        max: a[8],
        step: 1,
        class: "relative",
        value: a[18],
        $$slots: {
          label: [
            ve,
            ({ max: n }) => ({ 27: n }),
            ({ max: n }) => (n ? 134217728 : 0),
          ],
          default: [be],
        },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        (e = v("form")),
          g(l.$$.fragment),
          (t = P()),
          g(s.$$.fragment),
          (r = P()),
          g(f.$$.fragment),
          ($ = P()),
          g(m.$$.fragment),
          (o = P()),
          g(u.$$.fragment),
          w(e, "class", "grid gap-8");
      },
      m(n, i) {
        x(n, e, i),
          _(l, e, null),
          p(e, t),
          _(s, e, null),
          p(e, r),
          _(f, e, null),
          p(e, $),
          _(m, e, null),
          p(e, o),
          _(u, e, null),
          (k = !0);
      },
      p(n, i) {
        const N = {};
        i & 1 && (N.max = n[0]),
          i & 402653186 && (N.$$scope = { dirty: i, ctx: n }),
          l.$set(N);
        const S = {};
        i & 4 && (S.max = n[2]),
          i & 402653192 && (S.$$scope = { dirty: i, ctx: n }),
          s.$set(S);
        const C = {};
        i & 16 && (C.max = n[4]),
          i & 402653216 && (C.$$scope = { dirty: i, ctx: n }),
          f.$set(C);
        const q = {};
        i & 64 && (q.max = n[6]),
          i & 402653312 && (q.$$scope = { dirty: i, ctx: n }),
          m.$set(q);
        const D = {};
        i & 256 && (D.max = n[8]),
          i & 402653696 && (D.$$scope = { dirty: i, ctx: n }),
          u.$set(D);
      },
      i(n) {
        k ||
          (d(l.$$.fragment, n),
          d(s.$$.fragment, n),
          d(f.$$.fragment, n),
          d(m.$$.fragment, n),
          d(u.$$.fragment, n),
          (k = !0));
      },
      o(n) {
        h(l.$$.fragment, n),
          h(s.$$.fragment, n),
          h(f.$$.fragment, n),
          h(m.$$.fragment, n),
          h(u.$$.fragment, n),
          (k = !1);
      },
      d(n) {
        n && T(e), b(l), b(s), b(f), b(m), b(u);
      },
    }
  );
}
function xe(a) {
  let e, l;
  return (
    (e = new B({
      props: {
        title: "Phụ kiện",
        class: "w-96",
        $$slots: { default: [we] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, s) {
        _(e, t, s), (l = !0);
      },
      p(t, [s]) {
        const r = {};
        s & 268436479 && (r.$$scope = { dirty: s, ctx: t }), e.$set(r);
      },
      i(t) {
        l || (d(e.$$.fragment, t), (l = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (l = !1);
      },
      d(t) {
        b(e, t);
      },
    }
  );
}
function Te(a, e, l) {
  let t,
    s,
    r,
    f,
    $,
    m,
    o,
    u,
    k,
    n,
    { eventName: i } = e,
    { data: N } = e;
  const {
    accessories: {
      hatsAndHelmets: S,
      hatsAndHelmetsTexture: C,
      glasses: q,
      glassesTexture: D,
      ear: V,
      earTexture: Q,
      watches: z,
      watchesTexture: R,
      bracelets: E,
      braceletsTexture: U,
    },
    maxDrawableId: {
      hatsAndHelmets: F,
      glasses: G,
      ear: J,
      watches: K,
      bracelets: L,
    },
  } = N;
  return (
    M(a, S, (c) => l(1, (s = c))),
    M(a, q, (c) => l(3, (f = c))),
    M(a, V, (c) => l(5, (m = c))),
    M(a, z, (c) => l(7, (u = c))),
    M(a, E, (c) => l(9, (n = c))),
    M(a, F, (c) => l(0, (t = c))),
    M(a, G, (c) => l(2, (r = c))),
    M(a, J, (c) => l(4, ($ = c))),
    M(a, K, (c) => l(6, (o = c))),
    M(a, L, (c) => l(8, (k = c))),
    y(() => {
      const c = ee(i.changed, Object.entries(N.accessories));
      return () => {
        for (const W of c) W();
      };
    }),
    (a.$$set = (c) => {
      "eventName" in c && l(25, (i = c.eventName)),
        "data" in c && l(26, (N = c.data));
    }),
    [
      t,
      s,
      r,
      f,
      $,
      m,
      o,
      u,
      k,
      n,
      S,
      C,
      q,
      D,
      V,
      Q,
      z,
      R,
      E,
      U,
      F,
      G,
      J,
      K,
      L,
      i,
      N,
    ]
  );
}
class je extends X {
  constructor(e) {
    super(), Y(this, e, Te, xe, Z, { eventName: 25, data: 26 });
  }
}
export { je as default };
