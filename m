Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796696926;
	b=tsRaLkJVY46wkfji9Gp85PFYv+B3yf/b/hIoN+KTvbmHmUXy28OfzJbCwWf3HR/iPYTu
	 mpVduV42AbSR55ult5UeTWLxZ+yVIpsPziDfGB/n7vH0ebeJeQ5ghMs632R5Elqa2IbUq
	 wk1Vx5j72C7XK1lwxFj/dycvo5WZoSn5w5zUVk1NiHJhsrUybtZ0veLpDWUfaSQYezgqP
	 +360AcLS0G7HUp5+YWVs2Ob85HYL0Q/FvssEL1e6S+P/cu4CDjo6dtHph1N+OuDukySBL
	 lYPHOLlLlOb7824/jjoEDlCodtSv/3vfby3ozin6u3gKN0NqzE08jGbzEA/6yf9LD+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TScjcN5j+YTHdEf1lLH1hs4G1uwahNEWNW47oikrq+A=;
	b=OyZ3cqhvaffgSQpI3+DEw6UI6hu3NCdJbZUpZqLrkHjYyzhccybsyh6RNHaEFLT/sNMD
	 +6FYFNZm97EHkxPlf1XdaQFcB5US8bK9uiDzm5C33aV8PMb3N6MnNp8kQTABNeCmBgEvy
	 lg0Aglslp6DxGFcyO3nWJF/cNbPdKoU5vBKK7+egNid7KiswaIZT6L5Bm8y35yJkmlveq
	 6BM/4ApjjuS3Np7EWCYpQJqa4bsbTQhu/cJDnRdfsNGLRR5gocAv62PtUFbt4Y6kPVHLv
	 6bF1fL/YUM0kCRVPkTMRlViPO6pIHK8VrEb0kGEKzbMbzG8t4QHnh1fkPfunXUGO8LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+MvO5zB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1B0606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 02:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F1B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+MvO5zB
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a42b34e930so3288125f8f.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 18:28:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796696924; cv=none;
        d=google.com; s=arc-20260327;
        b=X7xWGzU1tJhvgUWbx2Mp+e0txK3a26cmTupTS/xmpy7dM1iWIKQJoepc5qH/aqphgQ
         1Ytx8IPsjw0l6vf4BBC88CCfJdq3ACtfYUxH77yOZrvtxUzZYAiGQxF+vPGxtZOOov21
         70l/E4UoOjP81Og6Gxps+XdJ5wcT+M3SI+TbDSf49IEHT6ggFqfhggejHFqViOv/+DQ8
         SQtcaHYDwWbSPnxMi0j70nKfJbiC8ADVC9LcBZn/5YcYwhpYvv8924kX7dbeWg7mpG5z
         1BJmyyimnk++N5DmatShkpLZh6XhIKLP1Vh66Va0eyyKQSnszDHfFG7Vbhhl/BDLjS8v
         AM4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TScjcN5j+YTHdEf1lLH1hs4G1uwahNEWNW47oikrq+A=;
        fh=by4OWOQi1is5LA2VCz3Oe9Z7appPPjXCsMMjrJ3eeAc=;
        b=Glc4XRbLnAcaZwSw5pEy2VJpbpoDpEHvbZAHZOCWPr4juiH2121zuX8YoJDVgK4NAK
         70To9n6k+PUVGHJmcjfziMTMzQFExAmQBJ8XeaVT5U1s+6sQuhXyXCmnZJn5wP0hXRr6
         kBoCrG/IFQ0uzb9C9tVmGckqE282Vh5HRJFLz2gpAtdzFNdDWXlzWCSzA8AARFXyOQG9
         TJOYubLvcNTjdg6un5Vsw4dheyPvJnhgBKcrlnH2uExMbSGLW9HWpqwYWMNhxwdU0IkO
         v2JlVEBd06xLwhVWW4RxKJuBmq70Bbdk+VvDeLWIU9HOcBxP8pKrtG7orYd2i/z/hJmy
         SZOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696924; x=1797301724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TScjcN5j+YTHdEf1lLH1hs4G1uwahNEWNW47oikrq+A=;
        b=S+MvO5zBBQnhqgu0wCK9rhIhqyW+dg9Nk629aPAW5TNHSQfbKECurrBfKWXcpEduBD
         5wUa2kzxBwzSrWnusS/L9CMTTKzoohEDolol8pO8C+J+PQyA3M9cX0oZ4kbumYTNmM0k
         k/KMi+sCrbj3ptorfftmZUSSxkTNwQZCBDSF43QcUOlsT89ThWWWxNT6W6DI7RU3iyn1
         29ZWYvsOKBXeXP8swTOF7w5CagbujW/OrAx3pu/At66FnrdmSDoQciSjiq+f6gJnY1pX
         DWMFlOjsJada215F/bvOza4QhB8A/QZfkVFKmNKwUkP1yal26ZxeWk860zY7aI7owi3R
         TJZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696924; x=1797301724;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TScjcN5j+YTHdEf1lLH1hs4G1uwahNEWNW47oikrq+A=;
        b=xfLTyrfopQOD86qgC/NkUDDW7PxXl3xT7GZ99Pkc/U6SrjfJPgNl/o+dqNWob62Vnk
         arRWd2A2jFXwluq1/Lq7FzicN8lHfizvuzzLGelXCdC73JeiXEnK8sYHYoYDiIiO93AD
         eKDNY08Bmc7zETs1XAmOW790vJEWUuKUQt3esIRsvj5L3RPLa+V8a6zSqfol7axFqAty
         +/5T1O1K+qRX+OkQG7tIi/rgaeqp5ImvNjyVxxJ/r049RHHcnROA4mhtEyQxKQEIe9Uv
         IIY7iYdIA9639+/7ONzkadlkXiOjQC2UCyqgn06WmTqsz4v+hQ8NXi6/DWha/f+rB+QX
         k8uA==
X-Forwarded-Encrypted: i=1; AL+hErGip8GNvSz/MLP4vhYa70XND6iSoz4gC2GC0aYrPHwPLQoU0RjO5U9OmyMVcTpY4+iUjfkRLM+ihX4RwjkFBgg=@vger.kernel.org
X-Gm-Message-State: APuU4Z87CdKmghaEIgxzzRP2diSG8T4zpIaCOaHjOpORsOUbj0ScS/kj
	w7ld5mGq6TdxaQLz4cXx3jNkipyy9y+llHLi9ODZIlH+j2YGOyMsLTj1RMhtaLrsHpQDLwcShxT
	U2vURPcZQlPyl6X4jvT4YsqkPj9pd3M4=
X-Gm-Gg: AZFdTZcgVDzIQb/GUnEJco14SYoPq70HfeY5uYDihUgY5jh5sTM+WUrIEe6/rtYPZks
	6Rxh/FqOoyHTXN1KVy0oTSkn4Gcf293+R+T9GY2HKD7+eBG4LKwbUZKPqWkw2kFIz/g+eaDpmph
	dejVef1nPYPzcoLnSGzftN2+nHGKeIJh3Anh5688kDylxHgB1sHrPkD3+lmw4IcoOr/bXLOXN50
	B8DrKCalIts4iyvnvva10JqfvWBQlDSlUO8ZOrpY+HFpgHLta7YS53yj5+Mf5OM00UD3vIXY8rk
	koRqJ1/6ocWSMPmfwkTtII9NeQk/PlmimvpieByj37IwTSTt9oDZ7Rx/JYrmgP+yVCu+AD1fJjn
	xnrNagYHuR4uzlZJbEw8Thg/4Rr/sj14aXWUAQhj3/U3r0plNEoU6P8op0Xn2uKLaBG2wEB0f9a
	KYFNHWpMElPx2FTEMrCA==
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id
 5b1f17b1804b1-4bbeb8ae760mr224904245e9.22.1796696923367; Mon, 07 Dec 2026
 18:28:43 -0800 (PST)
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
 <20261201161815.1637481-6-kunwu.chan@gmail.com> <4bf8cc09-20a9-42af-a04d-b640b785a32d@paulmck-laptop>
In-Reply-To: <4bf8cc09-20a9-42af-a04d-b640b785a32d@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Tue, 8 Dec 2026 10:28:31 +0800
X-Gm-Features: Aa3M54oSN_uGoSpq0eRnpdw5Pa9Xym5MIsqJQgqmqXX4UL_cmf6asFFeZ86xvGw
Message-ID: <CAN_Opa-P3Gv3z4OWpQ-8Duzx3oyZORoAsXYQLwWqLKfScaYauA@mail.gmail.com>
Subject: Re: [PATCH 05/17] rcutorture: Add selftests for console writer progress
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

On Tue, Dec 8, 2026 at 2:46=E2=80=AFAM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Wed, Dec 02, 2026 at 12:18:03AM +0800, Kunwu Chan wrote:
> > Cover legacy writer-progress detection in parse-console.sh before
> > changing how it compares or interprets counters.
> >
> > Require each parser invocation to exit successfully, then check the
> > diagnostic generated for that case.  Clear any previous diagnostic so a
> > reused result directory cannot supply a stale expected failure.
> >
> > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > ---
> >  .../bin/parse-console-progress-test.sh        | 72 +++++++++++++++++++
> >  1 file changed, 72 insertions(+)
> >  create mode 100755 tools/testing/selftests/rcutorture/bin/parse-consol=
e-progress-test.sh
> >
> > diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progr=
ess-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress=
-test.sh
> > new file mode 100755
> > index 000000000000..bc51b598291c
> > --- /dev/null
> > +++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-tes=
t.sh
> > @@ -0,0 +1,72 @@
> > +#!/bin/bash
> > +# SPDX-License-Identifier: GPL-2.0-only
> > +#
> > +# Check writer progress through parse-console.sh and its diagnostic fi=
les.
> > +# Usage: parse-console-progress-test.sh [parse-console.sh [result-dire=
ctory]]
> > +#
> > +# Author: Kunwu Chan <kunwu.chan@gmail.com>
> > +
> > +set -u
> > +
> > +bindir=3D"$(cd -- "$(dirname -- "$0")" && pwd)"
> > +parser=3D"${1:-$bindir/parse-console.sh}"
> > +if test "$#" -gt 1
> > +then
> > +     t=3D"$2"
> > +     mkdir -p "$t"
> > +else
> > +     t=3D"$(mktemp -d "${TMPDIR-/tmp}/parse-console-progress-test.XXXX=
XX")" || exit 1
> > +     trap 'rm -rf "$t"' EXIT
> > +fi
> > +mkdir -p "$t/tmp"
> > +t=3D"$(cd -- "$t" && pwd)"
> > +nchecks=3D0
> > +nfailed=3D0
> > +
> > +stats () {
> > +     printf '[   %s] srcud-torture: rtc: ffff888012345678 ver: %s tfle=
: 0 %s\n' \
> > +             "${3:-5.000000}" "$1" "$2"
>
> The point of this is to generate fake console.log data to test the
> torture-tests' console-progress checks?
>

Yes. Each call to stats() generates one writer-stat line for a synthetic
console.log. For example, legacy-stall gives parse-console.sh two samples
with "ver: 106" followed by the SUCCESS line, then checks for "GP HANG"
in console.log.diags.

Thanks,
Kunwu

>                                                         Thanx, Paul
>
> > +}
> > +
> > +check () {
> > +     local name=3D"$1" expected=3D"$2" pattern=3D"${3:-.}" actual stat=
us
> > +     local dir=3D"$t/$name"
> > +
> > +     mkdir -p "$dir"
> > +     cat > "$dir/console.log"
> > +     printf 'srcud-torture: End of test: SUCCESS\n' >> "$dir/console.l=
og"
> > +     rm -f -- "$dir/console.log.diags" || exit 1
> > +     # The parser reports these console failures through its diagnosti=
cs.
> > +     TORTURE_SUITE=3Drcu LC_ALL=3DC TMPDIR=3D"$t/tmp" PATH=3D"$bindir:=
$PATH" \
> > +             bash "$parser" "$dir/console.log" "$name" > "$dir/output"=
 2>&1
> > +     status=3D$?
> > +     printf '%s\n' "$status" > "$dir/exit-status"
> > +     actual=3Dpass
> > +     if test -s "$dir/console.log.diags"
> > +     then
> > +             actual=3Dfail
> > +     fi
> > +     nchecks=3D$((nchecks + 1))
> > +     if test "$status" -eq 0 && test "$actual" =3D "$expected" &&
> > +        { test "$expected" =3D pass || grep -Eq "$pattern" "$dir/conso=
le.log.diags"; }
> > +     then
> > +             echo "ok $nchecks - $name"
> > +     else
> > +             echo "not ok $nchecks - $name (parser exit $status, $actu=
al, expected $expected)"
> > +             cat "$dir/output"
> > +             if test -f "$dir/console.log.diags"
> > +             then
> > +                     cat "$dir/console.log.diags"
> > +             fi
> > +             nfailed=3D$((nfailed + 1))
> > +     fi
> > +}
> > +
> > +check legacy-progress pass < <(stats 106 ''; stats 107 '')
> > +check legacy-stall fail 'GP HANG' < <(stats 106 ''; stats 106 '')
> > +check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
> > +check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken =
'')
> > +check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats=
 1 '')
> > +
> > +echo "1..$nchecks"
> > +test "$nfailed" -eq 0
> > --
> > 2.43.0
> >
