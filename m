Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013451;
	b=f4B7b3wFECIF5aaIxT6NTkoAxDIsrzG3Ldr2IGHFTlhAsMP1IgLJsNQv+DYQZvBxU990
	 oVWIhj/PD4mZJtZ3A2gUL/XR4Kpkn7QkUBweoy04cDdWvO03UvqpG5uynWmuZm4msjp0y
	 C9pZiUVvs5NyQswckUHet4YpYQ4foYq0FvRkoY8v1/Pvi/apVDf/YsS68io4W45FgIh9j
	 X3PvLtGO03aujVOi4BaMdLxXNv64pCMj6/mvO8U+za5Ed7ZqI14PIl2LdEAh5VMYiBomK
	 Z44KZJOBV8VCnFbQXyzrRqLh4k8QLCcYWZrOW0kY51Up0czRzzv6VDOimCCK47tURdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
	b=xenYKGYHddfao/EDQYqUfaljRrYHLDgWnjB3eHZztDVE+f/wgMbTtblaSG491rBlUHmS
	 6up1LEMfLceUDEBeJOnHE0oXzet4BxTPV7cdCQu1MYWrYOblybB3YKGHOjtR88zoMt3yW
	 NxQ0ey98vu4IoApZmjs0eo1IEXUOr43P6SjeMWcCaZmLZEJjVaU9cbQV/bSzrwcXWnP4D
	 wd+hCFYBHPtNiBC6sf511vrY3QrRY/z+EtUzznOBuJ9XO7S9SzqF5BsE3QiE23JhEknPv
	 rr4yS46rz9bowCNrABu1QsdszA2ed5xJscTcpYzok0hY9ZldpDV3X6PWSwcLO8NaGbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593EA606A33E
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 18:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 593EA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-49d05d51553so9042305e9.2
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 10:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013450; cv=none;
        d=google.com; s=arc-20260327;
        b=rJZIQVcwKQIom9d0tht5+6+Gv0YjKDPRgsLqtMxC6DysdhOaenE1J9UmmFLOvCy8mc
         96v+pxPu6BIysKrLUtxJ4S500OHqRNGCv0ouZKwSwUw2UXusePiA0MWaKdjYVrJ9W3h2
         kkvZ8z0rzQwRG++OIuTO8LcZhCK4Z/ZR6mzRMDMQoDqL3mvG/wPIOIiJRohF0My+6Bxq
         mq7dpa9oHlc7vLqvS/XdIpgLN1nYHHNnEvA11LjmpiLWwQCZrORfIQ5ajFZuBVrd2eMb
         XwtJyvETT8Pk6/+G5KM9uw/w77iQ9R6HFBE8cEkAaalUeeOo3k7MISVZNPuoOK/fVg/e
         Xldg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        fh=z3wsJu/k58nvWyTW6OGiIOGMbHNDH4yXO7mS8GB1Rbs=;
        b=dmriox2NLaT23MTBqI9qxNywXj4HDIfwe6GYQ6dWIln65Pgm3CAEKma266+i17nfFn
         LaLTHb8HEAOEUNZSSXX5MyDpMoNELScklTl9uWEoWBwqMs2Fc+G9eKBId5tVjpYda3PH
         ZvlyQvnmsNgWTGXKUKhSfrUWfry4Ff+VJ0JriS1sZXf/NLAIFl8A+v+kg1BaWtsBwbKm
         c/GKb4BeKNm/YpKIkquLZJcLF892rpBKjnvP2eW+V6gwiMFFCRfaLXVvbbuGENA7/uHL
         eA6tXH4ZHnpwO583ZEV70SS7pqzHQLkHBCHm4wA6Jx88/xW+3pDWBy9WqLzxjCUCSwtM
         YlwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013450; x=1797618250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=UEjFI4dOmpxc0wkKH4aiIC98WN4PjVCBbkMf8zjTlxAX7wIQnaIuUgFjGz97FygRp/
         f5m3NONbezlWXRcUfFt5ZrPkrNEmCf++9epZRJ+2wRVXlIrre9NEFhOGTWXe5URi4+er
         n3+Q7ujcZw/9cVANPITqlzNeiwauWIHGXm2LK/7XTYm9c4j9i1rcUKP3Bics5KrGZI4q
         6xKaXtUkbet40wU+yyoT0/vGeFQXLq3+OLeR2VAovaUX07N1yR8W4JmbidwUidUNOkzQ
         el+lb9CVl8h/wSN3GyQ2bDJzV3b3mY+COkWVj/B5UMB5Dm38fuDym6a6sfBjdojqQc6M
         jXvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013450; x=1797618250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=fs039tBYi0RQOGQ4qlh4uludvsWGZ7D4+ulmIglqAhzqVyFkORgYsehCk+ZqrOOcAF
         b4DxUWgeoVczwtg3QwYQrQHC3cH4WkW8wJD8FkZgzLvcWnKCnB/e8bDgF+6xxB6eIkgz
         Rv+0CGdswoCjHHtHh52wgPF7zT5j+5BUXlyEYpkJ6xtjTijJHdHLGR/4msCwhm2EFtP5
         /8o1242vZFcWOd1V1Tj6rxTv8u6LZsnZSFx1rnejJawBZC+HM9o8Rk8yZ2nYEfH8h++W
         ddfffsAqQe4dQSFg9cXxkGnXZ2+FxbPX3yr0wSRqEproVHGaPBlx6neXQey22rou14lj
         K2ig==
X-Forwarded-Encrypted: i=1; AL+hErEcv2baf2Fq1UoOPL98dbDA/k2URq4BkXJtQOHEWtJ9UQULtSrrCmNloHllMKSSZ8X1AetlfkJEkoEqNV7PPn8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kUMHVJgC8OYuQTpgCeKiws7DAK7BxUt/yfWwhxlKZveccI9U1
	vJUOeWmrCaQtzrQ7udtc/Eemt8heHyv4RKcacjNR4OHRtLdBJe2ZzJlrELZ+G8FA552NLm/E2f9
	roe4oKhR3J0s/q+bkiUmyswTxAW1OPcc=
X-Gm-Gg: AZFdTZfFs6SIWn5svtRv+5F6v9PUz621F+KWURXKyPLUex/iyXfIvVaU9GCEimjASd6
	jcqu6rSP4Na9Y9SsPyWKj6fjXuE3cLHw+1B9StJeqotbzSuT9RYAJquWY2W5vldAXn0s4eoSSG1
	rt5LF5+NNk8MugVxHKFSv+ZmJnM4owBTd2vkxRoRLtanIETeai5ORNJgzc5MrBRiG8bmuy0rHVW
	oEq3aqck/nWhN4pGx2Gr87QELWT6lpZtI5VJ5CSWd4A1WHlUxC7CefhEYMnUg9CtzCgfLthXDRS
	FkmJlfiWe7WzELlhpTNFPUAu8SKWye0mZb1Ol+jI60htaU9LBhkkKhGV/ToQwUK2r756/Yj5ExP
	KzAet8vCyA3T5R/iwC5hvSJDhvupoJ0OsK6F6JbjDH9kLecxyVNS5Q+0yCyTrZ2NA9+PsfRBCXs
	8t88NVDjzg+6hAhfYQAiC25x75H/Z3Odd5HTW1kTA=
X-Received: by 2002:a05:600c:e548:10b0:4bc:4a5:e2de with SMTP id
 5b1f17b1804b1-4bc279c5d34mr49221935e9.1.1797013449296; Fri, 11 Dec 2026
 10:24:09 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
In-Reply-To: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:23:58 -0800
X-Gm-Features: Aa3M54pWX4OkEKbadh8JtyyLOCxabT0tB4F0K5q5Bm9PmU0ByLwffAl9_VPXOCA
Message-ID: <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:23=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.c=
om> wrote:
> >> Let's put the VARs into .BTF.inline instead.
> >
> > two different data sets for two different use cases, is it really a
> > good idea to lump them together? I'm trying to understand what's the
> > really disadvantage to separate vmlinux.global set of BTFs, and I
> > don't see much. why not?
>
> In my mind BTF for inline and for globals is for user space debuggers
> or in case of inline for libbpf re: Jiri's series.
>
> The kernel doesn't use them.
> So I don't buy size concern of combining two together.
> 2Mbyte or 13Mbyte mmaped is the same thing for user space.

I agree about kernel doesn't use it, but I think it's two different
use cases. Inlines (and any extras we'll include later on), is mostly
for tracers/profilers. Global variables might be useful, but certainly
isn't something that is assumed to be understood by tracers today, it
seems.

Seems like Omar and Stephen would really benefit from having ability
to have global variables embedded, while keeping much larger "tracing
extras" BTF separately, so that's just another vote for a separation.

But I do agree that maybe we should generalize vmlinux.inlines into
vmlinux.extras or something, so the naming makes more sense.

>
> Also if we start forking such inline vs global now it won't scale.
> resolve_btfid, sysfs, build system even packaing would need
> to be aware of such things.
> Then CI test matrix and kconfig multipliers
> I'd rather rename vmlinux.inline to .extra of whatever name
> and keep adding all future things to it.
>

+1 on rename and keeping proliferation of vmlinux.X to a minimum, but
some unbundling might be necessary and ok, perhaps?..

>
> >> Also drop DATASECs. kallsyms has the addresses.
> >> Without the offsets there is nothing to dedup, nothing overlaps, and
> >> kallsyms can stay where it is.
> >
> > for static globals name is not unique, so having offset/address would
> > allow to disambiguate them, no?
>
> idead of encoding file/CU in BTF makes sense to me.
>
> I mainly didn't like datasec because of dedup special cases.
> If you feel dedup concerns are overblown, then sure.

tbh, I haven't looked at the code and what extra complexity was added,
but I think we should start with what representation makes the most
sense, and then deal with implementation complexities. so let's settle
the former, and then we'll deal with the latter

>
> but vmlinux.global, vmlinux.macros (I'd love if we could store
> #defines into BTF somehow), and all other future BTF extensions
> for debugging and for userspace should go into one.
>
