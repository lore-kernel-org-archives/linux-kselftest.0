Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447665;
	b=oXAfEpp6+D1QtwnLexGDRUSeUuRBJcgIC3ve+hx0KEHesNb7ovsnAYnrrIeHG5h2x2rJ
	 8iCzU/XvYznid6DVkbt9ezx6SSB9ktra4h1Rhpn7ONNhvwBpn0tIR1HYScvkaYvU8Ryx3
	 6BxAfGaHZMwGr/Wj1ekb5vVJmrWQvLeA+7uj+3eUr74SCEBtjF1pI2q0FNWBTJRaWpyXP
	 ZuKXbtiSJFnekS2mdskdAUAXRauDcbpYeaoU7VfpgPPRAItZytn/0fm1SSFQeIH1z2p7N
	 0ALnfynUosm5P90IwFsVCJqH1rdWeFZy5//ThZK/t76yCLgLsYi7GOcYvaPNOGVlpIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447665;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6T+ulZmsAP+gbdbOf+8K7iM5ylb/bE8KIm2oD2G6XtY=;
	b=CYiV4P7YB8VfNsk9VsStmrWoEXa4xLZ4kmkMH7MZEJ/s9EGbJRedz6P+fw8s3Lkv7gUG
	 8v8z3NHilx3kaGB81EhS6JkzwA4avXpAcsTrkWPJMYZ6eClaMAP+Z3LkMechFgZyFZN/s
	 0SR64fahbVA/QtXdriJTrclcjufMz7uSFdlnDWXl/5To1F8KAm5bNxuzei9mm458yNDiD
	 DldWH1lJ4wK9TkLX4yjnzxFg1wrGQ23IdmrS/OJc6VJIZbFyF0Bdmsl4/TWPGdxkLnsfd
	 f/3pfqB6eB3c3YEceYyC45lfPIkDjOpm1hcjOHxTXlBc2RbzOVwXzUERjMapmgl/dsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+qCVVgB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA16606A33C;
	Wed, 16 Dec 2026 19:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+qCVVgB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 558891F0156A;
	Wed, 16 Dec 2026 19:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447665;
	bh=6T+ulZmsAP+gbdbOf+8K7iM5ylb/bE8KIm2oD2G6XtY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=W+qCVVgBrkwwlfDZEHIK5LzqxB3E9kKZ8V2enq155vwodrOYtz0PKxXIq5PLw64mE
	 M9iEXm0Oqj8/PQxbVUxN8Ourdpfm9mdPtDkQE9xYxM8VwyJlai7W5UFgpFJSbJ+grs
	 2GHnNXPkvTKnl6r3qpsRYDOww3MiTxFNay8M5YVKFUzyU8x2uJHVoM3TrC3ORd/Frf
	 25/j0xTZua6bngJn8Y+54emHpmAlzd+IcvMtZBVDzV/ODpPDHbY16u18vl/c+SlPEG
	 oMYKtlEhNweZIkkoKAlt6EIwVf2mX3sIrr/cGJISwn0D4nrT6LJt+REMJLL1+2yx05
	 Z1oSCdfcIm6Qg==
Subject: Re: [PATCH net-next v12 4/4] Documentation/netlink/specs: tc:
 describe fq_pie per-flow class stats
From: netdev-bot+sashiko@kernel.org
To: hemendranaik@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, jiri@resnulli.us,
 jhs@mojatatu.com, shuah@kernel.org, donald.hunter@gmail.com, ast@fiberby.net,
 toke@redhat.com, liuhangbin@kylinos.cn, j.koeppeler@tu-berlin.de,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 vishy0777@gmail.com, tahiliani@nitk.edu.in
Date: Wed, 16 Dec 2026 19:01:03 +0000
Message-ID: <179744766390.3136.16227427143697269834@kernel.org>
In-Reply-To: <20261215185434.389210-5-hemendranaik@gmail.com>
References: <20261215185434.389210-5-hemendranaik@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch adds two members to the end of the fixed-header
  struct `tc-fq-pie-xstats` in Documentation/netlink/specs/tc.yaml:…
- [Low] The doc string for the new `tc-fq-pie-cl-stats` member `avg-dq-
  rate` (tc.yaml lines 915-918) reads 'Current average dq_rate in…
- [Low] The series adds an anonymous uAPI enum `{
  TCA_FQ_PIE_XSTATS_QDISC, TCA_FQ_PIE_XSTATS_CLASS }`…

--

Documentation/netlink/specs: tc: describe fq_pie per-flow class stats

This adds a tc-fq-pie-cl-stats struct to the tc netlink spec. It extends
the tc-fq-pie-xstats fixed header with a type discriminator and a nested
class-stats member. It also corrects the units documented for the
tc-pie-xstats delay and avg-dq-rate members.

> diff --git a/Documentation/netlink/specs/tc.yaml b/Documentation/netlink/specs/tc.yaml
> index b6ccc645b0e33..1f25222750dde 100644
> --- a/Documentation/netlink/specs/tc.yaml
> +++ b/Documentation/netlink/specs/tc.yaml
> @@ -894,6 +894,32 @@ definitions:

[ ... ]

> +      -
> +        name: avg-dq-rate
> +        type: u32
> +        doc: Current average dq_rate in bytes/second,saturated at
> +              U32_MAX (class dumps only)

[Severity: Low]
This isn't a bug, but there's a missing space after the comma in
"bytes/second,saturated".

Should this doc also say that the value is only filled in when
dq-rate-estimating is non-zero? fq_pie_dump_class_stats() zeroes xstats
and sets avg_dq_rate only inside the estimator check:

net/sched/sch_fq_pie.c:fq_pie_dump_class_stats() {
    ...
		if (xstats.class_stats.dq_rate_estimating) {
			xstats.class_stats.avg_dq_rate =
				min_t(u64,
				      ((u64)READ_ONCE(flow->vars.avg_dq_rate) *
				       PSCHED_TICKS_PER_SEC) >> PIE_SCALE,
    ...
}

So a reported 0 can mean either that the estimator is off or that the rate
really is zero.

Separately, the commit message says:

  "Add the tc-fq-pie-cl-stats header for fq_pie per flow (class) stats"

tc-fq-pie-cl-stats is a struct nested inside tc-fq-pie-xstats, not a
header. The commit message also leaves out that the docs for all nine
existing tc-fq-pie-xstats members now end in "(qdisc dumps only)". Those
annotations look correct. Could the commit message mention them?

[ ... ]

>    -
>      name: tc-fq-pie-xstats
>      type: struct
> @@ -901,39 +927,48 @@ definitions:

[ ... ]

>        -
>          name: memory-usage
>          type: u32
> -        doc: Total memory across all queues
> +        doc: Total memory across all queues (qdisc dumps only)
> +      -
> +        name: type
> +        type: u32
> +        doc: TCA_FQ_PIE_XSTATS_QDISC (0) or TCA_FQ_PIE_XSTATS_CLASS (1)

[Severity: Low]
Could this member point to an enum definition instead of only naming the
C identifiers in the doc text? The series adds an anonymous uapi enum in
include/uapi/linux/pkt_sched.h:

enum {
	TCA_FQ_PIE_XSTATS_QDISC,
	TCA_FQ_PIE_XSTATS_CLASS,
};

netlink-raw allows enum: on struct members, and tc.yaml already uses enum
definitions for dualpi2.

Without that binding, _decode_struct() never calls _decode_enum() for this
member, so YNL prints a raw 0 or 1 instead of a name. The meaning of the
values also depends on the C header, which goes against keeping specs
self-contained.

The type member of tc-fq-codel-xstats has the same gap.

> +      -
> +        name: class-stats
> +        type: binary
> +        struct: tc-fq-pie-cl-stats
> +        doc: Class statistics of a particular flow (invoked via tc class show)

[Severity: Medium]
With type and class-stats added, the declared size of tc-fq-pie-xstats
grows from 36 to 64 bytes. Can this break YNL decoding of fq_pie qdiscs
on kernels that still send the 36-byte struct?

tc-fq-pie-xstats is the fixed-header for the fq_pie format of
tca-stats-app-msg. The Python decoder reads the whole declared struct
without checking the payload length:

tools/net/ynl/pyynl/lib/ynl.py:_decode_sub_msg() {
    ...
        if msg_format.fixed_header:
            decoded.update(self._decode_struct(attr.raw, msg_format.fixed_header))
    ...
}

tools/net/ynl/pyynl/lib/ynl.py:_decode_struct() {
    ...
                format_ = NlAttr.get_format(m.type, m.byte_order)
                [ value ] = format_.unpack_from(data, offset)
    ...
}

Kernels from before "net/sched: sch_fq_pie: add per-flow statistics via
class ops" send 36 bytes. With this spec, unpack_from() raises
struct.error when it reads type at offset 36.

Nothing catches that exception around the _decode_sub_msg() call. A
getqdisc dump or do request therefore aborts as soon as it reaches an
fq_pie qdisc.

The reverse case works: the old spec on a new kernel ignores the extra
bytes.

The in-tree tc-fq-qd-stats already behaves this way on older kernels.
However, neither this commit message nor the kernel-side commit mentions
the limitation for YNL users. The kernel-side commit does discuss old and
new iproute2.

Would a length-tolerant fixed-header decode in ynl.py make sense here? If
not, could the limitation at least be documented?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215185434.389210-1-hemendranaik%40gmail.com
