import {
  S as Ee,
  i as Fe,
  s as He,
  P as C,
  c as g,
  m as _,
  t as d,
  a as h,
  d as x,
  b as T,
  o as Je,
  e as Ke,
  g as A,
  h as b,
  j as P,
  k as v,
  l as w,
  n as p,
  p as M,
  A as j,
  B as k,
} from "./index-754e53ce.js";
import { P as q } from "./PopoverButton-a666ba12.js";
function Le(a) {
  let e, s, t;
  return (
    (s = new A({
      props: { title: "Texture", min: 0, max: a[2], step: 1, value: a[31] },
    })),
    {
      c() {
        (e = b("form")), g(s.$$.fragment), v(e, "class", "grid gap-8");
      },
      m(l, r) {
        w(l, e, r), _(s, e, null), (t = !0);
      },
      p(l, r) {
        const o = {};
        r[0] & 4 && (o.max = l[2]), s.$set(o);
      },
      i(l) {
        t || (d(s.$$.fragment, l), (t = !0));
      },
      o(l) {
        h(s.$$.fragment, l), (t = !1);
      },
      d(l) {
        l && M(e), x(s);
      },
    }
  );
}
function Re(a) {
  let e, s;
  return (
    (e = new C({
      props: {
        title: "Thiết lập phụ",
        $$slots: { default: [Le] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 4) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function Ue(a) {
  let e, s;
  return (
    (e = new q({ props: { $$slots: { default: [Re] }, $$scope: { ctx: a } } })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 4) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function Ve(a) {
  let e,
    s,
    t = a[1][0] + "",
    l,
    r,
    o,
    m = a[72] + "",
    c;
  return {
    c() {
      (e = b("div")),
        (s = b("small")),
        (l = j(t)),
        (r = P()),
        (o = b("small")),
        (c = j(m)),
        v(s, "class", "text-primary-500"),
        v(
          e,
          "class",
          "flex justify-between px-8 text-primary-300 leading-none"
        ),
        v(e, "slot", "label");
    },
    m(u, $) {
      w(u, e, $), p(e, s), p(s, l), p(e, r), p(e, o), p(o, c);
    },
    p(u, $) {
      $[0] & 2 && t !== (t = u[1][0] + "") && k(l, t),
        $[2] & 1024 && m !== (m = u[72] + "") && k(c, m);
    },
    d(u) {
      u && M(e);
    },
  };
}
function We(a) {
  let e, s, t;
  return (
    (s = new A({
      props: { title: "Texture", min: 0, max: a[5], step: 1, value: a[33] },
    })),
    {
      c() {
        (e = b("form")), g(s.$$.fragment), v(e, "class", "grid gap-8");
      },
      m(l, r) {
        w(l, e, r), _(s, e, null), (t = !0);
      },
      p(l, r) {
        const o = {};
        r[0] & 32 && (o.max = l[5]), s.$set(o);
      },
      i(l) {
        t || (d(s.$$.fragment, l), (t = !0));
      },
      o(l) {
        h(s.$$.fragment, l), (t = !1);
      },
      d(l) {
        l && M(e), x(s);
      },
    }
  );
}
function Xe(a) {
  let e, s;
  return (
    (e = new C({
      props: {
        title: "Thiết lập phụ",
        $$slots: { default: [We] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 32) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function Ye(a) {
  let e, s;
  return (
    (e = new q({ props: { $$slots: { default: [Xe] }, $$scope: { ctx: a } } })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 32) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function Ze(a) {
  let e,
    s,
    t = a[4][0] + "",
    l,
    r,
    o,
    m = a[72] + "",
    c;
  return {
    c() {
      (e = b("div")),
        (s = b("small")),
        (l = j(t)),
        (r = P()),
        (o = b("small")),
        (c = j(m)),
        v(s, "class", "text-primary-500"),
        v(
          e,
          "class",
          "flex justify-between px-8 text-primary-300 leading-none"
        ),
        v(e, "slot", "label");
    },
    m(u, $) {
      w(u, e, $), p(e, s), p(s, l), p(e, r), p(e, o), p(o, c);
    },
    p(u, $) {
      $[0] & 16 && t !== (t = u[4][0] + "") && k(l, t),
        $[2] & 1024 && m !== (m = u[72] + "") && k(c, m);
    },
    d(u) {
      u && M(e);
    },
  };
}
function ye(a) {
  let e, s, t;
  return (
    (s = new A({
      props: { title: "Texture", min: 0, max: a[8], step: 1, value: a[35] },
    })),
    {
      c() {
        (e = b("form")), g(s.$$.fragment), v(e, "class", "grid gap-8");
      },
      m(l, r) {
        w(l, e, r), _(s, e, null), (t = !0);
      },
      p(l, r) {
        const o = {};
        r[0] & 256 && (o.max = l[8]), s.$set(o);
      },
      i(l) {
        t || (d(s.$$.fragment, l), (t = !0));
      },
      o(l) {
        h(s.$$.fragment, l), (t = !1);
      },
      d(l) {
        l && M(e), x(s);
      },
    }
  );
}
function et(a) {
  let e, s;
  return (
    (e = new C({
      props: {
        title: "Thiết lập phụ",
        $$slots: { default: [ye] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 256) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function tt(a) {
  let e, s;
  return (
    (e = new q({ props: { $$slots: { default: [et] }, $$scope: { ctx: a } } })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 256) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function lt(a) {
  let e,
    s,
    t = a[7][0] + "",
    l,
    r,
    o,
    m = a[72] + "",
    c;
  return {
    c() {
      (e = b("div")),
        (s = b("small")),
        (l = j(t)),
        (r = P()),
        (o = b("small")),
        (c = j(m)),
        v(s, "class", "text-primary-500"),
        v(
          e,
          "class",
          "flex justify-between px-8 text-primary-300 leading-none"
        ),
        v(e, "slot", "label");
    },
    m(u, $) {
      w(u, e, $), p(e, s), p(s, l), p(e, r), p(e, o), p(o, c);
    },
    p(u, $) {
      $[0] & 128 && t !== (t = u[7][0] + "") && k(l, t),
        $[2] & 1024 && m !== (m = u[72] + "") && k(c, m);
    },
    d(u) {
      u && M(e);
    },
  };
}
function st(a) {
  let e, s, t;
  return (
    (s = new A({
      props: { title: "Texture", min: 0, max: a[11], step: 1, value: a[37] },
    })),
    {
      c() {
        (e = b("form")), g(s.$$.fragment), v(e, "class", "grid gap-8");
      },
      m(l, r) {
        w(l, e, r), _(s, e, null), (t = !0);
      },
      p(l, r) {
        const o = {};
        r[0] & 2048 && (o.max = l[11]), s.$set(o);
      },
      i(l) {
        t || (d(s.$$.fragment, l), (t = !0));
      },
      o(l) {
        h(s.$$.fragment, l), (t = !1);
      },
      d(l) {
        l && M(e), x(s);
      },
    }
  );
}
function at(a) {
  let e, s;
  return (
    (e = new C({
      props: {
        title: "Thiết lập phụ",
        $$slots: { default: [st] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 2048) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function rt(a) {
  let e, s;
  return (
    (e = new q({ props: { $$slots: { default: [at] }, $$scope: { ctx: a } } })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 2048) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function nt(a) {
  let e,
    s,
    t = a[10][0] + "",
    l,
    r,
    o,
    m = a[72] + "",
    c;
  return {
    c() {
      (e = b("div")),
        (s = b("small")),
        (l = j(t)),
        (r = P()),
        (o = b("small")),
        (c = j(m)),
        v(s, "class", "text-primary-500"),
        v(
          e,
          "class",
          "flex justify-between px-8 text-primary-300 leading-none"
        ),
        v(e, "slot", "label");
    },
    m(u, $) {
      w(u, e, $), p(e, s), p(s, l), p(e, r), p(e, o), p(o, c);
    },
    p(u, $) {
      $[0] & 1024 && t !== (t = u[10][0] + "") && k(l, t),
        $[2] & 1024 && m !== (m = u[72] + "") && k(c, m);
    },
    d(u) {
      u && M(e);
    },
  };
}
function ot(a) {
  let e, s, t;
  return (
    (s = new A({
      props: { title: "Texture", min: 0, max: a[14], step: 1, value: a[39] },
    })),
    {
      c() {
        (e = b("form")), g(s.$$.fragment), v(e, "class", "grid gap-8");
      },
      m(l, r) {
        w(l, e, r), _(s, e, null), (t = !0);
      },
      p(l, r) {
        const o = {};
        r[0] & 16384 && (o.max = l[14]), s.$set(o);
      },
      i(l) {
        t || (d(s.$$.fragment, l), (t = !0));
      },
      o(l) {
        h(s.$$.fragment, l), (t = !1);
      },
      d(l) {
        l && M(e), x(s);
      },
    }
  );
}
function ut(a) {
  let e, s;
  return (
    (e = new C({
      props: {
        title: "Thiết lập phụ",
        $$slots: { default: [ot] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 16384) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function ft(a) {
  let e, s;
  return (
    (e = new q({ props: { $$slots: { default: [ut] }, $$scope: { ctx: a } } })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 16384) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function $t(a) {
  let e,
    s,
    t = a[13][0] + "",
    l,
    r,
    o,
    m = a[72] + "",
    c;
  return {
    c() {
      (e = b("div")),
        (s = b("small")),
        (l = j(t)),
        (r = P()),
        (o = b("small")),
        (c = j(m)),
        v(s, "class", "text-primary-500"),
        v(
          e,
          "class",
          "flex justify-between px-8 text-primary-300 leading-none"
        ),
        v(e, "slot", "label");
    },
    m(u, $) {
      w(u, e, $), p(e, s), p(s, l), p(e, r), p(e, o), p(o, c);
    },
    p(u, $) {
      $[0] & 8192 && t !== (t = u[13][0] + "") && k(l, t),
        $[2] & 1024 && m !== (m = u[72] + "") && k(c, m);
    },
    d(u) {
      u && M(e);
    },
  };
}
function pt(a) {
  let e, s, t;
  return (
    (s = new A({
      props: { title: "Texture", min: 0, max: a[17], step: 1, value: a[41] },
    })),
    {
      c() {
        (e = b("form")), g(s.$$.fragment), v(e, "class", "grid gap-8");
      },
      m(l, r) {
        w(l, e, r), _(s, e, null), (t = !0);
      },
      p(l, r) {
        const o = {};
        r[0] & 131072 && (o.max = l[17]), s.$set(o);
      },
      i(l) {
        t || (d(s.$$.fragment, l), (t = !0));
      },
      o(l) {
        h(s.$$.fragment, l), (t = !1);
      },
      d(l) {
        l && M(e), x(s);
      },
    }
  );
}
function mt(a) {
  let e, s;
  return (
    (e = new C({
      props: {
        title: "Thiết lập phụ",
        $$slots: { default: [pt] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 131072) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function ct(a) {
  let e, s;
  return (
    (e = new q({ props: { $$slots: { default: [mt] }, $$scope: { ctx: a } } })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 131072) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function it(a) {
  let e,
    s,
    t = a[16][0] + "",
    l,
    r,
    o,
    m = a[72] + "",
    c;
  return {
    c() {
      (e = b("div")),
        (s = b("small")),
        (l = j(t)),
        (r = P()),
        (o = b("small")),
        (c = j(m)),
        v(s, "class", "text-primary-500"),
        v(
          e,
          "class",
          "flex justify-between px-8 text-primary-300 leading-none"
        ),
        v(e, "slot", "label");
    },
    m(u, $) {
      w(u, e, $), p(e, s), p(s, l), p(e, r), p(e, o), p(o, c);
    },
    p(u, $) {
      $[0] & 65536 && t !== (t = u[16][0] + "") && k(l, t),
        $[2] & 1024 && m !== (m = u[72] + "") && k(c, m);
    },
    d(u) {
      u && M(e);
    },
  };
}
function gt(a) {
  let e, s, t;
  return (
    (s = new A({
      props: { title: "Texture", min: 0, max: a[20], step: 1, value: a[43] },
    })),
    {
      c() {
        (e = b("form")), g(s.$$.fragment), v(e, "class", "grid gap-8");
      },
      m(l, r) {
        w(l, e, r), _(s, e, null), (t = !0);
      },
      p(l, r) {
        const o = {};
        r[0] & 1048576 && (o.max = l[20]), s.$set(o);
      },
      i(l) {
        t || (d(s.$$.fragment, l), (t = !0));
      },
      o(l) {
        h(s.$$.fragment, l), (t = !1);
      },
      d(l) {
        l && M(e), x(s);
      },
    }
  );
}
function _t(a) {
  let e, s;
  return (
    (e = new C({
      props: {
        title: "Thiết lập phụ",
        $$slots: { default: [gt] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 1048576) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function dt(a) {
  let e, s;
  return (
    (e = new q({ props: { $$slots: { default: [_t] }, $$scope: { ctx: a } } })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 1048576) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function ht(a) {
  let e,
    s,
    t = a[19][0] + "",
    l,
    r,
    o,
    m = a[72] + "",
    c;
  return {
    c() {
      (e = b("div")),
        (s = b("small")),
        (l = j(t)),
        (r = P()),
        (o = b("small")),
        (c = j(m)),
        v(s, "class", "text-primary-500"),
        v(
          e,
          "class",
          "flex justify-between px-8 text-primary-300 leading-none"
        ),
        v(e, "slot", "label");
    },
    m(u, $) {
      w(u, e, $), p(e, s), p(s, l), p(e, r), p(e, o), p(o, c);
    },
    p(u, $) {
      $[0] & 524288 && t !== (t = u[19][0] + "") && k(l, t),
        $[2] & 1024 && m !== (m = u[72] + "") && k(c, m);
    },
    d(u) {
      u && M(e);
    },
  };
}
function xt(a) {
  let e, s, t;
  return (
    (s = new A({
      props: { title: "Texture", min: 0, max: a[23], step: 1, value: a[45] },
    })),
    {
      c() {
        (e = b("form")), g(s.$$.fragment), v(e, "class", "grid gap-8");
      },
      m(l, r) {
        w(l, e, r), _(s, e, null), (t = !0);
      },
      p(l, r) {
        const o = {};
        r[0] & 8388608 && (o.max = l[23]), s.$set(o);
      },
      i(l) {
        t || (d(s.$$.fragment, l), (t = !0));
      },
      o(l) {
        h(s.$$.fragment, l), (t = !1);
      },
      d(l) {
        l && M(e), x(s);
      },
    }
  );
}
function bt(a) {
  let e, s;
  return (
    (e = new C({
      props: {
        title: "Thiết lập phụ",
        $$slots: { default: [xt] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 8388608) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function vt(a) {
  let e, s;
  return (
    (e = new q({ props: { $$slots: { default: [bt] }, $$scope: { ctx: a } } })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 8388608) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function Tt(a) {
  let e,
    s,
    t = a[22][0] + "",
    l,
    r,
    o,
    m = a[72] + "",
    c;
  return {
    c() {
      (e = b("div")),
        (s = b("small")),
        (l = j(t)),
        (r = P()),
        (o = b("small")),
        (c = j(m)),
        v(s, "class", "text-primary-500"),
        v(
          e,
          "class",
          "flex justify-between px-8 text-primary-300 leading-none"
        ),
        v(e, "slot", "label");
    },
    m(u, $) {
      w(u, e, $), p(e, s), p(s, l), p(e, r), p(e, o), p(o, c);
    },
    p(u, $) {
      $[0] & 4194304 && t !== (t = u[22][0] + "") && k(l, t),
        $[2] & 1024 && m !== (m = u[72] + "") && k(c, m);
    },
    d(u) {
      u && M(e);
    },
  };
}
function wt(a) {
  let e, s, t;
  return (
    (s = new A({
      props: { title: "Texture", min: 0, max: a[26], step: 1, value: a[47] },
    })),
    {
      c() {
        (e = b("form")), g(s.$$.fragment), v(e, "class", "grid gap-8");
      },
      m(l, r) {
        w(l, e, r), _(s, e, null), (t = !0);
      },
      p(l, r) {
        const o = {};
        r[0] & 67108864 && (o.max = l[26]), s.$set(o);
      },
      i(l) {
        t || (d(s.$$.fragment, l), (t = !0));
      },
      o(l) {
        h(s.$$.fragment, l), (t = !1);
      },
      d(l) {
        l && M(e), x(s);
      },
    }
  );
}
function Mt(a) {
  let e, s;
  return (
    (e = new C({
      props: {
        title: "Thiết lập phụ",
        $$slots: { default: [wt] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 67108864) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function At(a) {
  let e, s;
  return (
    (e = new q({ props: { $$slots: { default: [Mt] }, $$scope: { ctx: a } } })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 67108864) | (l[2] & 2048) && (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function jt(a) {
  let e,
    s,
    t = a[25][0] + "",
    l,
    r,
    o,
    m = a[72] + "",
    c;
  return {
    c() {
      (e = b("div")),
        (s = b("small")),
        (l = j(t)),
        (r = P()),
        (o = b("small")),
        (c = j(m)),
        v(s, "class", "text-primary-500"),
        v(
          e,
          "class",
          "flex justify-between px-8 text-primary-300 leading-none"
        ),
        v(e, "slot", "label");
    },
    m(u, $) {
      w(u, e, $), p(e, s), p(s, l), p(e, r), p(e, o), p(o, c);
    },
    p(u, $) {
      $[0] & 33554432 && t !== (t = u[25][0] + "") && k(l, t),
        $[2] & 1024 && m !== (m = u[72] + "") && k(c, m);
    },
    d(u) {
      u && M(e);
    },
  };
}
function kt(a) {
  let e, s, t;
  return (
    (s = new A({
      props: { title: "Texture", min: 0, max: a[29], step: 1, value: a[49] },
    })),
    {
      c() {
        (e = b("form")), g(s.$$.fragment), v(e, "class", "grid gap-8");
      },
      m(l, r) {
        w(l, e, r), _(s, e, null), (t = !0);
      },
      p(l, r) {
        const o = {};
        r[0] & 536870912 && (o.max = l[29]), s.$set(o);
      },
      i(l) {
        t || (d(s.$$.fragment, l), (t = !0));
      },
      o(l) {
        h(s.$$.fragment, l), (t = !1);
      },
      d(l) {
        l && M(e), x(s);
      },
    }
  );
}
function Pt(a) {
  let e, s;
  return (
    (e = new C({
      props: {
        title: "Thiết lập phụ",
        $$slots: { default: [kt] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 536870912) | (l[2] & 2048) &&
          (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function Ct(a) {
  let e, s;
  return (
    (e = new q({ props: { $$slots: { default: [Pt] }, $$scope: { ctx: a } } })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 536870912) | (l[2] & 2048) &&
          (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function Nt(a) {
  let e,
    s,
    t = a[28][0] + "",
    l,
    r,
    o,
    m = a[72] + "",
    c;
  return {
    c() {
      (e = b("div")),
        (s = b("small")),
        (l = j(t)),
        (r = P()),
        (o = b("small")),
        (c = j(m)),
        v(s, "class", "text-primary-500"),
        v(
          e,
          "class",
          "flex justify-between px-8 text-primary-300 leading-none"
        ),
        v(e, "slot", "label");
    },
    m(u, $) {
      w(u, e, $), p(e, s), p(s, l), p(e, r), p(e, o), p(o, c);
    },
    p(u, $) {
      $[0] & 268435456 && t !== (t = u[28][0] + "") && k(l, t),
        $[2] & 1024 && m !== (m = u[72] + "") && k(c, m);
    },
    d(u) {
      u && M(e);
    },
  };
}
function Bt(a) {
  let e, s, t, l, r, o, m, c, u, $, U, N, V, B, W, S, X, D, Y, Q, G;
  return (
    (s = new A({
      props: {
        title: "Mặt nạ",
        min: 0,
        max: a[0],
        step: 1,
        class: "relative",
        value: a[30],
        $$slots: {
          label: [
            Ve,
            ({ max: n }) => ({ 72: n }),
            ({ max: n }) => [0, 0, n ? 1024 : 0],
          ],
          default: [Ue],
        },
        $$scope: { ctx: a },
      },
    })),
    (l = new A({
      props: {
        title: "Phụ kiện trên cổ",
        min: 0,
        max: a[3],
        step: 1,
        class: "relative",
        value: a[32],
        $$slots: {
          label: [
            Ze,
            ({ max: n }) => ({ 72: n }),
            ({ max: n }) => [0, 0, n ? 1024 : 0],
          ],
          default: [Ye],
        },
        $$scope: { ctx: a },
      },
    })),
    (o = new A({
      props: {
        title: "Áo khoác",
        min: 0,
        max: a[6],
        step: 1,
        class: "relative",
        value: a[34],
        $$slots: {
          label: [
            lt,
            ({ max: n }) => ({ 72: n }),
            ({ max: n }) => [0, 0, n ? 1024 : 0],
          ],
          default: [tt],
        },
        $$scope: { ctx: a },
      },
    })),
    (c = new A({
      props: {
        title: "Áo trong",
        min: 0,
        max: a[9],
        step: 1,
        class: "relative",
        value: a[36],
        $$slots: {
          label: [
            nt,
            ({ max: n }) => ({ 72: n }),
            ({ max: n }) => [0, 0, n ? 1024 : 0],
          ],
          default: [rt],
        },
        $$scope: { ctx: a },
      },
    })),
    ($ = new A({
      props: {
        title: "Áo giáp",
        min: 0,
        max: a[12],
        step: 1,
        class: "relative",
        value: a[38],
        $$slots: {
          label: [
            $t,
            ({ max: n }) => ({ 72: n }),
            ({ max: n }) => [0, 0, n ? 1024 : 0],
          ],
          default: [ft],
        },
        $$scope: { ctx: a },
      },
    })),
    (N = new A({
      props: {
        title: "Balo & dù",
        min: 0,
        max: a[15],
        step: 1,
        class: "relative",
        value: a[40],
        $$slots: {
          label: [
            it,
            ({ max: n }) => ({ 72: n }),
            ({ max: n }) => [0, 0, n ? 1024 : 0],
          ],
          default: [ct],
        },
        $$scope: { ctx: a },
      },
    })),
    (B = new A({
      props: {
        title: "Tay",
        min: 0,
        max: a[18],
        step: 1,
        class: "relative",
        value: a[42],
        $$slots: {
          label: [
            ht,
            ({ max: n }) => ({ 72: n }),
            ({ max: n }) => [0, 0, n ? 1024 : 0],
          ],
          default: [dt],
        },
        $$scope: { ctx: a },
      },
    })),
    (S = new A({
      props: {
        title: "Quần",
        min: 0,
        max: a[21],
        step: 1,
        class: "relative",
        value: a[44],
        $$slots: {
          label: [
            Tt,
            ({ max: n }) => ({ 72: n }),
            ({ max: n }) => [0, 0, n ? 1024 : 0],
          ],
          default: [vt],
        },
        $$scope: { ctx: a },
      },
    })),
    (D = new A({
      props: {
        title: "Giày",
        min: 0,
        max: a[24],
        step: 1,
        class: "relative",
        value: a[46],
        $$slots: {
          label: [
            jt,
            ({ max: n }) => ({ 72: n }),
            ({ max: n }) => [0, 0, n ? 1024 : 0],
          ],
          default: [At],
        },
        $$scope: { ctx: a },
      },
    })),
    (Q = new A({
      props: {
        title: "Decals",
        min: 0,
        max: a[27],
        step: 1,
        class: "relative",
        value: a[48],
        $$slots: {
          label: [
            Nt,
            ({ max: n }) => ({ 72: n }),
            ({ max: n }) => [0, 0, n ? 1024 : 0],
          ],
          default: [Ct],
        },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        (e = b("form")),
          g(s.$$.fragment),
          (t = P()),
          g(l.$$.fragment),
          (r = P()),
          g(o.$$.fragment),
          (m = P()),
          g(c.$$.fragment),
          (u = P()),
          g($.$$.fragment),
          (U = P()),
          g(N.$$.fragment),
          (V = P()),
          g(B.$$.fragment),
          (W = P()),
          g(S.$$.fragment),
          (X = P()),
          g(D.$$.fragment),
          (Y = P()),
          g(Q.$$.fragment),
          v(e, "class", "grid gap-8 max-h-[36rem] overflow-auto pr-4");
      },
      m(n, i) {
        w(n, e, i),
          _(s, e, null),
          p(e, t),
          _(l, e, null),
          p(e, r),
          _(o, e, null),
          p(e, m),
          _(c, e, null),
          p(e, u),
          _($, e, null),
          p(e, U),
          _(N, e, null),
          p(e, V),
          _(B, e, null),
          p(e, W),
          _(S, e, null),
          p(e, X),
          _(D, e, null),
          p(e, Y),
          _(Q, e, null),
          (G = !0);
      },
      p(n, i) {
        const O = {};
        i[0] & 1 && (O.max = n[0]),
          (i[0] & 6) | (i[2] & 3072) && (O.$$scope = { dirty: i, ctx: n }),
          s.$set(O);
        const z = {};
        i[0] & 8 && (z.max = n[3]),
          (i[0] & 48) | (i[2] & 3072) && (z.$$scope = { dirty: i, ctx: n }),
          l.$set(z);
        const E = {};
        i[0] & 64 && (E.max = n[6]),
          (i[0] & 384) | (i[2] & 3072) && (E.$$scope = { dirty: i, ctx: n }),
          o.$set(E);
        const F = {};
        i[0] & 512 && (F.max = n[9]),
          (i[0] & 3072) | (i[2] & 3072) && (F.$$scope = { dirty: i, ctx: n }),
          c.$set(F);
        const H = {};
        i[0] & 4096 && (H.max = n[12]),
          (i[0] & 24576) | (i[2] & 3072) && (H.$$scope = { dirty: i, ctx: n }),
          $.$set(H);
        const J = {};
        i[0] & 32768 && (J.max = n[15]),
          (i[0] & 196608) | (i[2] & 3072) && (J.$$scope = { dirty: i, ctx: n }),
          N.$set(J);
        const K = {};
        i[0] & 262144 && (K.max = n[18]),
          (i[0] & 1572864) | (i[2] & 3072) &&
            (K.$$scope = { dirty: i, ctx: n }),
          B.$set(K);
        const L = {};
        i[0] & 2097152 && (L.max = n[21]),
          (i[0] & 12582912) | (i[2] & 3072) &&
            (L.$$scope = { dirty: i, ctx: n }),
          S.$set(L);
        const R = {};
        i[0] & 16777216 && (R.max = n[24]),
          (i[0] & 100663296) | (i[2] & 3072) &&
            (R.$$scope = { dirty: i, ctx: n }),
          D.$set(R);
        const I = {};
        i[0] & 134217728 && (I.max = n[27]),
          (i[0] & 805306368) | (i[2] & 3072) &&
            (I.$$scope = { dirty: i, ctx: n }),
          Q.$set(I);
      },
      i(n) {
        G ||
          (d(s.$$.fragment, n),
          d(l.$$.fragment, n),
          d(o.$$.fragment, n),
          d(c.$$.fragment, n),
          d($.$$.fragment, n),
          d(N.$$.fragment, n),
          d(B.$$.fragment, n),
          d(S.$$.fragment, n),
          d(D.$$.fragment, n),
          d(Q.$$.fragment, n),
          (G = !0));
      },
      o(n) {
        h(s.$$.fragment, n),
          h(l.$$.fragment, n),
          h(o.$$.fragment, n),
          h(c.$$.fragment, n),
          h($.$$.fragment, n),
          h(N.$$.fragment, n),
          h(B.$$.fragment, n),
          h(S.$$.fragment, n),
          h(D.$$.fragment, n),
          h(Q.$$.fragment, n),
          (G = !1);
      },
      d(n) {
        n && M(e), x(s), x(l), x(o), x(c), x($), x(N), x(B), x(S), x(D), x(Q);
      },
    }
  );
}
function St(a) {
  let e, s;
  return (
    (e = new C({
      props: {
        title: "Quần áo",
        class: "w-96",
        $$slots: { default: [Bt] },
        $$scope: { ctx: a },
      },
    })),
    {
      c() {
        g(e.$$.fragment);
      },
      m(t, l) {
        _(e, t, l), (s = !0);
      },
      p(t, l) {
        const r = {};
        (l[0] & 1073741823) | (l[2] & 2048) &&
          (r.$$scope = { dirty: l, ctx: t }),
          e.$set(r);
      },
      i(t) {
        s || (d(e.$$.fragment, t), (s = !0));
      },
      o(t) {
        h(e.$$.fragment, t), (s = !1);
      },
      d(t) {
        x(e, t);
      },
    }
  );
}
function Dt(a, e, s) {
  let t,
    l,
    r,
    o,
    m,
    c,
    u,
    $,
    U,
    N,
    V,
    B,
    W,
    S,
    X,
    D,
    Y,
    Q,
    G,
    n,
    i,
    O,
    z,
    E,
    F,
    H,
    J,
    K,
    L,
    R,
    { eventName: I } = e,
    { data: Z } = e;
  const {
    clothes: {
      mask: y,
      maskTexture: Ce,
      scarfAndChains: ee,
      scarfAndChainsTexture: Ne,
      jackets: te,
      jacketsTexture: Be,
      shirt: le,
      shirtTexture: Se,
      bodyArmor: se,
      bodyArmorTexture: De,
      bagsAndParachute: ae,
      bagsAndParachuteTexture: Qe,
      hands: re,
      handsTexture: qe,
      pants: ne,
      pantsTexture: Ge,
      shoes: oe,
      shoesTexture: Ie,
      decals: ue,
      decalsTexture: Oe,
    },
    maxDrawableId: {
      mask: fe,
      maskTexture: $e,
      scarfAndChains: pe,
      scarfAndChainsTexture: me,
      jackets: ce,
      jacketsTexture: ie,
      shirt: ge,
      shirtTexture: _e,
      bodyArmor: de,
      bodyArmorTexture: he,
      bagsAndParachute: xe,
      bagsAndParachuteTexture: be,
      hands: ve,
      handsTexture: Te,
      pants: we,
      pantsTexture: Me,
      shoes: Ae,
      shoesTexture: je,
      decals: ke,
      decalsTexture: Pe,
    },
  } = Z;
  return (
    T(a, y, (f) => s(1, (l = f))),
    T(a, ee, (f) => s(4, (m = f))),
    T(a, te, (f) => s(7, ($ = f))),
    T(a, le, (f) => s(10, (V = f))),
    T(a, se, (f) => s(13, (S = f))),
    T(a, ae, (f) => s(16, (Y = f))),
    T(a, re, (f) => s(19, (n = f))),
    T(a, ne, (f) => s(22, (z = f))),
    T(a, oe, (f) => s(25, (H = f))),
    T(a, ue, (f) => s(28, (L = f))),
    T(a, fe, (f) => s(0, (t = f))),
    T(a, $e, (f) => s(2, (r = f))),
    T(a, pe, (f) => s(3, (o = f))),
    T(a, me, (f) => s(5, (c = f))),
    T(a, ce, (f) => s(6, (u = f))),
    T(a, ie, (f) => s(8, (U = f))),
    T(a, ge, (f) => s(9, (N = f))),
    T(a, _e, (f) => s(11, (B = f))),
    T(a, de, (f) => s(12, (W = f))),
    T(a, he, (f) => s(14, (X = f))),
    T(a, xe, (f) => s(15, (D = f))),
    T(a, be, (f) => s(17, (Q = f))),
    T(a, ve, (f) => s(18, (G = f))),
    T(a, Te, (f) => s(20, (i = f))),
    T(a, we, (f) => s(21, (O = f))),
    T(a, Me, (f) => s(23, (E = f))),
    T(a, Ae, (f) => s(24, (F = f))),
    T(a, je, (f) => s(26, (J = f))),
    T(a, ke, (f) => s(27, (K = f))),
    T(a, Pe, (f) => s(29, (R = f))),
    Je(() => {
      const f = Ke(I.changed, Object.entries(Z.clothes));
      return () => {
        for (const ze of f) ze();
      };
    }),
    (a.$$set = (f) => {
      "eventName" in f && s(70, (I = f.eventName)),
        "data" in f && s(71, (Z = f.data));
    }),
    [
      t,
      l,
      r,
      o,
      m,
      c,
      u,
      $,
      U,
      N,
      V,
      B,
      W,
      S,
      X,
      D,
      Y,
      Q,
      G,
      n,
      i,
      O,
      z,
      E,
      F,
      H,
      J,
      K,
      L,
      R,
      y,
      Ce,
      ee,
      Ne,
      te,
      Be,
      le,
      Se,
      se,
      De,
      ae,
      Qe,
      re,
      qe,
      ne,
      Ge,
      oe,
      Ie,
      ue,
      Oe,
      fe,
      $e,
      pe,
      me,
      ce,
      ie,
      ge,
      _e,
      de,
      he,
      xe,
      be,
      ve,
      Te,
      we,
      Me,
      Ae,
      je,
      ke,
      Pe,
      I,
      Z,
    ]
  );
}
class Gt extends Ee {
  constructor(e) {
    super(),
      Fe(this, e, Dt, St, He, { eventName: 70, data: 71 }, null, [-1, -1, -1]);
  }
}
export { Gt as default };
