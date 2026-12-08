Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796716635;
	b=S5ZsI8XwYhQ9CYgl6ExGdWf/9CP3hjgPBKHrcG+0xsabvJEaNFUev7t291c7AiuiNaOh
	 A3kQXWP7NKs0R8NVYIk1gBlT9SHfwZaDjaF8fNggL2gvpSPAB/zLa+4jTlqG0O9fEBKZl
	 RmTlRbIK6RYgWZWQ8qct+ORvypcMcfbueX9i4bPQxHha0RSSzSXyATbdKP+rIoEdjlWNg
	 wKA3Qt5gOgFhW+C5xZxRlSk7KfcFxPqbWpiQl2GlB9Q6PCEaRPvcAML02rNJv3ZP6ViG+
	 xdWk+Fz5KEbD5UQmSlbPvYNNQZAXjDLDmsUjPp3/lTrhRqZflqPxwFLxcX72MiTWDNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=54Vy/K4KY/vxdV8S7aHLufRGTkdbhlX2nfq7CtfciXM=;
	b=pHTuMEfBpFMy+uAdhUZcY21Js5jgsIy1J+pufpvEczEZVVFe7ijAVKQ3D49Z0JNTh5gT
	 oCcxgJS9+Q7FcDp5+Dk43vJQ3TbxfQlKwwxpZwdN7TCcyBVcg9hrEfFT8GVwkphwudBDu
	 qKr0S0EWJJAKfUfvq4ZnGjH7H7/qS30eWnlWMGw0stVl7sSPiGzdFu7om7kgg9bn0/moT
	 RNel1Nk6y/Dg5voAG6kRE4zrQ0xhi/ex9dTTzUYBHqJClfG+JyObOgB8pt35QsnIa/B+s
	 0KxV4y7joy/6SOShMm9E7wJBZce48ql6noODPqnzJEzpyDcF2c1QbMYng7oWoc/v45A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A+Oqa95A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC64E606A32D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 07:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC64E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A+Oqa95A
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so6509705e9.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 23:57:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796716633; cv=none;
        d=google.com; s=arc-20260327;
        b=D/+MnG/ZSR1Cu8tWz3uMBkNcKt6Rey8bwGJDMED8S0++wDG11WNS+F0c5E4n9C82Ly
         iyAXEpnamfAiVmCdSb604jriOiOByxcBC+OdM5rRWLGixrzjse7Shv3KfDFWejk+vkH/
         jUusIfFUdnAv+9GKje/yZCph+/nWvp+lgcfLfOlmNNjeY20usTwBJd9dQ9OkBMgssoh9
         bUNVTF2tRG0prHGPW+inigHwmxeLuCCXaVP1MimkMnETYU3weT9OS9efvXKDH2yj2Uoj
         IMMnE8DbdQ2RGa9S1tHy7W/JjGMAu9p7Fb+dsTlbGRaLtXkTsnlRemrLA7SfIu45y38c
         AoAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=54Vy/K4KY/vxdV8S7aHLufRGTkdbhlX2nfq7CtfciXM=;
        fh=y5peLwGfdm+IWKWPWx1oRjhMAvpWCeDzYiOgU3L8eec=;
        b=oUm0HOws7ig9IirgjGaQmEoo2hf+n17FYAl/OniTI3TZPLNHO49LxENMip0cMkWARc
         mmROPOte0XX/egmOOzqO5YE/te+81ISXVwJiJpSI+W80uqdO/znkfRYakMUiLTHD4gD0
         jMt4Fc8GpGL/hFbBGJlhLZMvMJWyJzyuxg7zsy1FGAn85FCL374ebJv1yzehiW64YNRW
         Tk0gv+9AaTdLZQ/soZgy+VMXV3NabGtMoPZ/vLvxzumnxPfLMHoCXISTf99kffT67/vp
         UZJUBWwW06WdnA5uYefZTEvLx/oIIziKpFYi408geE2XE8NP4XsgDZZiWrhuEEJoRANg
         rvmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716633; x=1797321433; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=54Vy/K4KY/vxdV8S7aHLufRGTkdbhlX2nfq7CtfciXM=;
        b=A+Oqa95AW2l1D8Tsp+/fvz7r3Oc6CDF9CeQxmM0+HaXR4yge7x48bc+bo6nB6Fh5pq
         ZC9JrI6qZkopX5d/l2lurfvpHG3LwGiwx8aFO/Gl53RDSd9P1oEYfqEvzLnYu/0OXpmX
         eBXycC8m6GfgFksAsklhao6GoUfxg8lkmtTI2XbwIMsNFTP3nG3ti66ck0ZqngmQC47h
         2HfHK+SeWvREB6oQtRINVG8NtbdBVRdgoYSjTIF4+DuUW5+9yoFbUgyjTsVDEffjg9Nj
         ndSp0DAf1DzKUnvPpuM62DtKeeqsQi95sPhRxudey7DqNH/4F/UsOoxi+Jy6h3mFjZcu
         6v8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716633; x=1797321433;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=54Vy/K4KY/vxdV8S7aHLufRGTkdbhlX2nfq7CtfciXM=;
        b=qIYOfmnpNGclcszT5UjYFNUBsQoiicCZ3Qn88LKQoxRGBxNqKo+KiiP9wNdEqSk4sH
         cJBPPdaxTWil6BkuHS+HhKZbJl2UI2GjZouaiPLj+WvwqnzQcTIW/Oxs/LYutLiFWjl0
         jq1OgiDc4bxu7mRzZ/l6tI9w81xhfu9PY/sGI2trkrvmLLMd9Vu1ndhq06nFa7GNC+Ig
         LrpvJ3lgNE7VerCH0ZMEqmvpNCG5sQSR9fElgAXmiZTzl8HDS01Hhh0awXSX5MjwKRoC
         WBuB114lzyHeQgs9edjx1AfWy/WnzPR4HQtnJw75zxA58digoMOf03Tc/P4u+qpPFRFB
         dS9g==
X-Forwarded-Encrypted: i=1; AL+hErEsD5WR6AFJmDOzLx47C2VItX5RNnXzm+nZPQ8aI5D2NJu+na1rye4fiPtxIC4f3fR6jlc7MdfHR3KB3TZcv0g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nVxag4xB9rUJzI9DhagbFzmp3J5td+fXUckYpnKE6uW0AE7e0
	fB1zOE0H9sANG0oZlLKZEgcvimXbq36AHtqe+PXF7vB9M84m27z5o/O8eueQmZrDtJg7iZmCZjb
	k1XYrF7F0zYMa9BasFEGV2QklC42TQsc=
X-Gm-Gg: AZFdTZdY5wmkDuJ+8BgrtrqnlYbzxW7G/TjCoRl4N2uYutR0eiEkvEJdQPMgc7b3i0Z
	/XVe32E3QI8epUGX5YUTc6W50CRqIQvRT7Pq5yl1qjYAWZ9C0bs+zHNpccY2Kr213SR/zQ6xyu2
	Y1uubrWjRwB6KPPlpyWnaBe83Pmccur1BXNpb6yE44GbF7usqXoISHBxPrlf1RmE10+rEhpHuFl
	4h1ajIK/N2peky7F+uNjurDU5YVCQzJTend9N7By1JY3YhvQYzwtAqruIRjyC59QBbfx4zBzuII
	A30S6NdvZE1sH/tNEzJlKwnV5+UGC4EzEEQs94VGn1H+k/JhXpiQ9nT62hJa2J8eLNGQRDuj3QL
	Gf+engePvdLxXCltU3zVw1t8GIm6n0CSLHIYo5BuRFfzc8KhwHGZwkBA4R/7Sl8px9mi5YvALbv
	85h34yueZuNfvC6Pwf1g==
X-Received: by 2002:a05:600c:4311:b0:4a0:20b4:ba93 with SMTP id
 5b1f17b1804b1-4bc06bf0434mr25421505e9.16.1796716632415; Mon, 07 Dec 2026
 23:57:12 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-13-kunwu.chan@gmail.com> <186505af-83ed-4a4d-9c6f-27bc8257181f@paulmck-laptop>
In-Reply-To: <186505af-83ed-4a4d-9c6f-27bc8257181f@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Tue, 8 Dec 2026 15:56:59 +0800
X-Gm-Features: Aa3M54qor251uEAUVgv1o92PvrKUeZ4jzsE4JbOCykXesGdnmEibuLBw8GonUJ8
Message-ID: <CAN_Opa-hQHR1HBVG1_2AB2a_BYaOJpfo=_EhKSFn=Nwz955org@mail.gmail.com>
Subject: Re: [PATCH 12/17] rcutorture: Check NMI coverage
To: paulmck@kernel.org
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com, 
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org, 
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org, 
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org, 
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org, 
	shuah@kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:20=E2=80=AFAM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Wed, Dec 02, 2026 at 12:18:10AM +0800, Kunwu Chan wrote:
> > Periodic statistics use printk continuations and can split across
> > console lines. Emit a single NMI coverage summary after the perf
> > events and statistics thread stop and the callback barrier completes.
> >
> > Require one valid summary followed by SUCCESS from the same flavor.
> > Return 0 if the requested coverage is present or 4 if it is absent.
> > Return 1 if the record is invalid or missing, or the run failed.
> >
> > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > ---
> >  kernel/rcu/rcutorture.c                       | 22 ++++++
> >  .../rcutorture/bin/kvm-recheck-nmi.sh         | 72 +++++++++++++++++++
> >  2 files changed, 94 insertions(+)
> >  create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-=
nmi.sh
> >
> > diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > index 8905abe8725e..60c2f4cdccc6 100644
> > --- a/kernel/rcu/rcutorture.c
> > +++ b/kernel/rcu/rcutorture.c
> > @@ -3468,6 +3468,27 @@ rcu_torture_stats_print(void)
> >       writer_gp_snap =3D writer_gp;
> >  }
> >
> > +/* Print one complete record after the NMI sources stop and callbacks =
drain. */
> > +static void rcu_torture_nmi_coverage_print(void)
> > +{
> > +     unsigned long count, samples =3D 0;
> > +     unsigned int too_old =3D 0;
> > +     int i;
> > +
> > +     for (i =3D 0; i < ARRAY_SIZE(rcu_torture_nmi_pipe); i++) {
> > +             count =3D atomic_long_read(&rcu_torture_nmi_pipe[i]);
> > +             samples +=3D count;
> > +             if (i > 1 && count)
> > +                     too_old =3D 1;
> > +     }
> > +     pr_alert("%s%s NMI coverage: reads=3D%lu samples=3D%lu too-old=3D=
%u calls=3D%lu callbacks=3D%lu\n",
> > +              torture_type, TORTURE_FLAG,
> > +              (unsigned long)atomic_long_read(&n_rcu_torture_nmi_read)=
,
> > +              samples, too_old,
> > +              (unsigned long)atomic_long_read(&n_rcu_torture_nmi_call)=
,
> > +              (unsigned long)atomic_long_read(&n_rcu_torture_nmi_cb));
> > +}
> > +
> >  /*
> >   * Periodically prints torture statistics, if periodic statistics prin=
ting
> >   * was specified via the stat_interval module parameter.
> > @@ -4730,6 +4751,7 @@ rcu_torture_cleanup(void)
> >       rcu_torture_mem_dump_obj();
> >
> >       rcu_torture_stats_print();  /* -After- the stats thread is stoppe=
d! */
> > +     rcu_torture_nmi_coverage_print();
> >
> >       if (err_segs_recorded) {
> >               pr_alert("Failure/close-call rcutorture reader segments:\=
n");
> > diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh =
b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
> > new file mode 100755
> > index 000000000000..8a0e2fbc0660
> > --- /dev/null
> > +++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
> > @@ -0,0 +1,72 @@
> > +#!/bin/bash
> > +# SPDX-License-Identifier: GPL-2.0-only
> > +#
> > +# Usage: kvm-recheck-nmi.sh resdir [readers|calls|both]
> > +# Exit codes are 0 for coverage, 1 for failure, and 4 for untested.
>
> Could you please expand on this?
>
> As I understand it, the idea is to run this after a kvm.sh run in order
> to check for proper testing of NMIs.  Although the "resdir" above could
> be interpreted as implying this, it would be good to let the reader know
> the intent.

That's right. The guest can report SUCCESS even if the run didn't
exercise the requested NMI path.

rcutorture.c could check the same counters. I kept the coverage check
on the host so the tester can choose readers, calls, or both after the
run and check the same log without changing the normal torture result.

The checker doesn't need a separate probe for guest NMI support. For
example, suppose an NMI reader sampled a protected object but no
callbacks were submitted from NMI. An otherwise clean run passes in
readers mode and skips in both mode. The reader sample shows that an
NMI occurred, and the missing callback submission explains the SKIP.

I'll expand the script header in v2:

# Check NMI coverage after a kvm.sh run.
# Usage: kvm-recheck-nmi.sh resdir [readers|calls|both]
#
# Pass the scenario result directory containing console.log. rcutorture
# prints the final counts after the NMI sources stop and pending callbacks
# drain. The log must contain exactly one final NMI coverage summary
# followed by SUCCESS from the same torture flavor.
#
# readers requires at least one protected object sampled from NMI.
# calls requires at least one callback submitted from NMI and a matching
# number of completions. both (the default) requires both.
#
# Exit 0 if a successful run has the requested coverage. Exit 4 (SKIP)
# if the run succeeded with a valid summary but lacked that coverage.
# SKIP alone does not tell us whether the guest supports NMIs. Exit 1
# if the run failed, a required record is missing or invalid, or a
# counter check failed.

Thanks,
Kunwu

>
> Also, a natural question that someone reading this might ask is "wouldn't
> this be smaller and simpler if incorporated directly into rcutorture.c?"
> Presumably, the difficulty is making rcutorture.c work out whether the
> system that it is running on supports NMIs.  But either way, *something*
> needs to make this supports-NMIs determination.  How should the person
> reading this comment header make this determination?
>
> Or am I missing the purpose of this script?
>
>                                                         Thanx, Paul
>
> > +# Author: Kunwu Chan <kunwu.chan@gmail.com>
> > +
> > +resdir=3D"${1-}"
> > +mode=3D"${2-both}"
> > +case "$mode" in
> > +readers|calls|both) ;;
> > +*) echo "Usage: $0 resdir [readers|calls|both]" >&2; exit 1 ;;
> > +esac
> > +if test -z "$resdir" || test ! -f "$resdir/console.log" ||
> > +   test ! -r "$resdir/console.log"
> > +then
> > +     echo "FAIL: unreadable console.log in $resdir" >&2
> > +     exit 1
> > +fi
> > +
> > +LC_ALL=3DC awk -v mode=3D"$mode" '
> > +function fail(message) { print "FAIL: " message; exit 1 }
> > +function skip(message) { print "SKIP: " message; exit 4 }
> > +{
> > +     sub(/\r$/, "")
> > +     sub(/^\[[[:space:]]*[0-9]+\.[0-9]+\][[:space:]]*/, "")
> > +     sub(/^\[[[:space:]]*[CT][0-9]+\][[:space:]]*/, "")
> > +}
> > +/printk messages dropped/ { dropped =3D 1 }
> > +/^[^[:space:]]+-torture:[[:space:]]+NMI coverage:([[:space:]]|$)/ {
> > +     if (++summaries !=3D 1 || results || NF !=3D 8 ||
> > +         $4 !~ /^reads=3D(0|[1-9][0-9]*)$/ ||
> > +         $5 !~ /^samples=3D(0|[1-9][0-9]*)$/ ||
> > +         $6 !~ /^too-old=3D[01]$/ ||
> > +         $7 !~ /^calls=3D(0|[1-9][0-9]*)$/ ||
> > +         $8 !~ /^callbacks=3D(0|[1-9][0-9]*)$/) {
> > +             malformed =3D 1
> > +             next
> > +     }
> > +     flavor =3D $1
> > +     reads =3D substr($4, 7)
> > +     samples =3D substr($5, 9)
> > +     too_old =3D ($6 =3D=3D "too-old=3D1")
> > +     calls =3D substr($7, 7)
> > +     callbacks =3D substr($8, 11)
> > +}
> > +/^[^[:space:]]+-torture:(---)?[[:space:]]+End of test:/ {
> > +     result_flavor =3D $1
> > +     sub(/---$/, "", result_flavor)
> > +     if (++results !=3D 1 || result_flavor !=3D flavor || $5 !~ /^SUCC=
ESS:?$/)
> > +             bad_result =3D 1
> > +}
> > +END {
> > +     if (dropped) fail("console reports dropped printk messages")
> > +     if (!summaries) fail("missing final NMI coverage summary")
> > +     if (malformed) fail("invalid, duplicate or misplaced NMI coverage=
 summary")
> > +     if (bad_result || !results) fail("missing matching successful tes=
t completion")
> > +     if (too_old) fail("NMI reader observed a too-old object")
> > +     # Compare decimal strings exactly, including counts beyond awk pr=
ecision.
> > +     if (length(samples) > length(reads) ||
> > +         (length(samples) =3D=3D length(reads) && "n" samples > "n" re=
ads))
> > +             fail("NMI object samples exceed reader count")
> > +     if (mode !=3D "readers" && "n" calls !=3D "n" callbacks)
> > +             fail("NMI callback count differs after cleanup")
> > +     if (mode !=3D "calls" && samples =3D=3D "0")
> > +             skip("no protected object sampled from NMI")
> > +     if (mode !=3D "readers" && calls =3D=3D "0")
> > +             skip("no callback submitted from NMI")
> > +     printf "PASS: NMI reads=3D%s object-samples=3D%s calls=3D%s callb=
acks=3D%s\n", \
> > +             reads, samples, calls, callbacks
> > +}' < "$resdir/console.log"
> > --
> > 2.43.0
> >
